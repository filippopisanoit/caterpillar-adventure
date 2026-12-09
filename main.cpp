#include <QApplication>
#include <FelgoApplication>

#include <QDebug>
#include <QDir>
#include <QFileInfo>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QRegularExpression>
#include <QVariantList>

// Uncomment this line to add Felgo Hot Reload and use hot reloading with your custom C++ code
//#include <FelgoHotReload>

static QVariantList findLevelNumbers(const QUrl &mainQmlUrl)
{
    const QUrl levelsUrl = mainQmlUrl.resolved(QUrl(QStringLiteral("levels/")));
    const QString levelsPath = levelsUrl.scheme() == QStringLiteral("qrc")
        ? QStringLiteral(":") + levelsUrl.path()
        : levelsUrl.toLocalFile();
    const QDir levelsDirectory(levelsPath);
    const QRegularExpression levelName(QStringLiteral("^Level([0-9]{3})[.]ui[.]qml$"));

    QVariantList levelNumbers;
    const auto files = levelsDirectory.entryList(QDir::Files, QDir::Name);
    for (const QString &file : files) {
        const auto match = levelName.match(file);
        if (match.hasMatch()) {
            const int levelNumber = match.captured(1).toInt();
            if (levelNumber > 0)
                levelNumbers.append(levelNumber);
        }
    }
    if (levelNumbers.isEmpty())
        qWarning() << "No numbered levels found in" << levelsDirectory.absolutePath();
    return levelNumbers;
}

int main(int argc, char *argv[])
{
    QApplication app(argc, argv);

    FelgoApplication felgo;

    // Use Felgo's default font instead of platform-specific fonts
    felgo.setPreservePlatformFonts(false);

    QQmlApplicationEngine engine;
    felgo.initialize(&engine);

    // Set an optional license key from project file
    // This does not work if using Felgo Developer App, only for Felgo Cloud Builds and local builds
    felgo.setLicenseKey(PRODUCT_LICENSE_KEY);

    // use this during development
    // for PUBLISHING, use the entry point below
    felgo.setMainQmlFileName(QStringLiteral("qml/Main.qml"));

    // use this instead of the above call to avoid deployment of the qml files and compile them into the binary with qt's resource system qrc
    // this is the preferred deployment option for publishing apps to the app stores, because then your qml files and js files are protected
    // to avoid deployment of your qml files and images, also comment the deploy_resources command in the CMakeLists file
    // also see the CMakeLists.txt file for more details
    //felgo.setMainQmlFileName(QStringLiteral("qrc:/qml/Main.qml"));

    const QString mainQmlFile = felgo.mainQmlFileName();
    const QUrl mainQmlUrl = mainQmlFile.startsWith(QStringLiteral("qrc:"))
            || mainQmlFile.startsWith(QStringLiteral("file:"))
        ? QUrl(mainQmlFile)
        : QUrl::fromLocalFile(QFileInfo(mainQmlFile).absoluteFilePath());
    engine.rootContext()->setContextProperty(QStringLiteral("availableLevelNumbers"), findLevelNumbers(mainQmlUrl));
    engine.load(mainQmlUrl);

    // to start your project with Felgo Hot Reload, comment (remove) the lines "felgo.setMainQmlFileName ..." & "engine.load ...",
    // and uncomment the line below
    //FelgoHotReload felgoHotReload(&engine);

    return app.exec();
}
