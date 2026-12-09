pragma ComponentBehavior: Bound

import QtQuick
import QtMultimedia
import QtCore as Core
import QtQuick.Controls as Controls
import Felgo
import "../components"

Scene {
    id: gameScene

    enum Phase { Menu, Loading, Playing, GameOver, LevelCleared, Victory }

    required property var levelNumbers
    property int levelIndex: 0
    readonly property int levelNumber: levelNumbers[levelIndex] ?? 0
    readonly property int cellSize: 24
    readonly property int startingLives: 3
    property int lives: startingLives
    property int score: 0
    property int levelEntryScore: 0
    property int phase: GameScene.Menu
    property bool splashFinished: false
    readonly property bool loadFailed: phase === GameScene.Loading
                                      && (!levelNumber || level.loadFailed)

    Core.Settings {
        id: records
        category: "scores"
        property int highScore: 0
    }

    Timer {
        interval: 2000
        running: gameScene.phase === GameScene.LevelCleared || gameScene.phase === GameScene.Victory

        onTriggered: {
            if (gameScene.phase === GameScene.Victory) {
                gameScene.showMenu()
            } else {
                gameScene.levelEntryScore = gameScene.score
                gameScene.loadLevel(gameScene.levelIndex + 1)
            }
        }
    }

    component MenuButton: Controls.Button {
        id: button

        width: 180
        height: 40
        anchors.horizontalCenter: parent.horizontalCenter
        font.pixelSize: 16

        contentItem: Text {
            text: button.text
            font: button.font
            color: "#14251d"
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
        }

        background: Rectangle {
            radius: 8
            color: button.down ? "#9dc568" : (button.hovered ? "#d4efa6" : "#b9de87")
            border.width: button.visualFocus ? 2 : 0
            border.color: "#ffffff"
        }
    }

    SoundEffect {
        id: biteSound

        source: Qt.resolvedUrl("../../assets/apple-bite.wav")
        volume: 0.6
    }

    function canEnterCell(cell) {
        if (!level.containsCell(cell.x, cell.y))
            return false

        const center = Qt.point((cell.x + 0.5) * cellSize, (cell.y + 0.5) * cellSize)
        const body = physicsWorld.bodyAt(center)
        return !body || body.target.entityType !== "levelBlocker"
    }

    Rectangle {
        id: viewport
        color: "#14251d"
        anchors.fill: parent
        clip: true
        focus: gameScene.phase === GameScene.Playing
        Keys.enabled: gameScene.phase === GameScene.Playing
        Keys.onLeftPressed: caterpillar.steer(-1, 0)
        Keys.onRightPressed: caterpillar.steer(1, 0)
        Keys.onUpPressed: caterpillar.steer(0, -1)
        Keys.onDownPressed: caterpillar.steer(0, 1)


        Item {
            id: world
            visible: gameScene.phase !== GameScene.Menu && gameScene.phase !== GameScene.Loading

            PhysicsWorld {
                id: physicsWorld
                gravity: Qt.point(0, 0)
                debugDrawVisible: false
            }

            Level {
                id: level
                layoutSource: gameScene.levelNumber > 0
                              ? Qt.resolvedUrl("../levels/Level" + String(gameScene.levelNumber).padStart(3, "0") + ".ui.qml")
                              : ""
                onLoaded: Qt.callLater(gameScene.beginLevel)
                cellSize: gameScene.cellSize
                visibleArea: Qt.rect(-world.x, -world.y, viewport.width, viewport.height)
            }

            Caterpillar {
                id: caterpillar
                visible: level.ready
                cellSize: gameScene.cellSize
                startHead: level.startHead
                startDirection: level.startDirection
                canEnterCell: gameScene.canEnterCell
                hasApple: level.hasApple
                movementEnabled: gameScene.phase === GameScene.Playing
                z: 1

                onBlockedChanged: {
                    if (blocked && gameScene.phase === GameScene.Playing) {
                        gameScene.lives--
                        gameScene.phase = GameScene.GameOver
                    }
                }

                onArrived: cell => {
                    if (level.collectApple(cell)) {
                        biteSound.play()
                        caterpillar.grow()
                        gameScene.score++
                        if (gameScene.score > records.highScore) {
                            records.highScore = gameScene.score
                            records.sync()
                        }
                        if (level.applesRemaining === 0) {
                            gameScene.phase = gameScene.levelIndex + 1 < gameScene.levelNumbers.length
                                              ? GameScene.LevelCleared : GameScene.Victory
                        }
                    }
                }
            }

            Item {
                id: cameraTarget
                x: caterpillar.headCenter.x
                y: caterpillar.headCenter.y
            }
        }

        Camera {
            gameWindowSize: Qt.point(viewport.width, viewport.height)
            entityContainer: world
            focusedObject: cameraTarget
            mouseAreaEnabled: false
        }
    }

    Rectangle {
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        height: 34
        color: "#163124"
        visible: gameScene.splashFinished && gameScene.phase !== GameScene.Menu
                 && gameScene.phase !== GameScene.Loading

        Row {
            anchors.centerIn: parent
            spacing: 15

            Repeater {
                model: [qsTr("Level %1").arg(gameScene.levelNumber),
                        qsTr("Score %1").arg(gameScene.score),
                        qsTr("Lives %1").arg(gameScene.lives)]

                delegate: Text {
                    required property string modelData

                    text: modelData
                    color: "#f1f7e7"
                    font.pixelSize: 13
                    font.bold: true
                }
            }
        }
    }

    Rectangle {
        anchors.fill: parent
        color: "#b0102119"
        visible: gameScene.splashFinished && gameScene.phase !== GameScene.Playing
        TapHandler { }

        Rectangle {
            width: parent.width - 44
            height: panel.implicitHeight + 44
            anchors.centerIn: parent
            radius: 14
            color: "#213b2d"
            border.color: "#496750"

            Column {
                id: panel

                width: parent.width - 30
                anchors.centerIn: parent
                spacing: 12

                Text {
                    width: parent.width
                    horizontalAlignment: Text.AlignHCenter
                    wrapMode: Text.WordWrap
                    color: "#f4faeb"
                    font.pixelSize: 26
                    font.bold: true
                    text: {
                        switch (gameScene.phase) {
                        case GameScene.Menu: return qsTr("Caterpillar Adventure")
                        case GameScene.GameOver: return qsTr("Game over")
                        case GameScene.LevelCleared: return qsTr("Level complete!")
                        case GameScene.Victory: return qsTr("You win!")
                        default: return gameScene.loadFailed ? qsTr("Unable to load level") : qsTr("Loading…")
                        }
                    }
                }

                Text {
                    width: parent.width
                    horizontalAlignment: Text.AlignHCenter
                    color: "#cfddc5"
                    font.pixelSize: 15
                    visible: gameScene.phase !== GameScene.Loading
                    text: gameScene.phase === GameScene.Menu
                          ? qsTr("High score: %1").arg(records.highScore)
                          : qsTr("Score: %1").arg(gameScene.score)
                }

                MenuButton {
                    text: qsTr("Play")
                    visible: gameScene.phase === GameScene.Menu
                    onClicked: gameScene.beginRun()
                }

                MenuButton {
                    text: qsTr("Retry")
                    visible: gameScene.phase === GameScene.GameOver && gameScene.lives > 0
                    onClicked: {
                        gameScene.score = gameScene.levelEntryScore
                        gameScene.loadLevel(gameScene.levelIndex)
                    }
                }

                MenuButton {
                    text: qsTr("Main menu")
                    visible: gameScene.phase === GameScene.GameOver || gameScene.loadFailed
                    onClicked: gameScene.showMenu()
                }
            }
        }
    }

    function startGame() {
        splashFinished = true
    }

    function showMenu() {
        phase = GameScene.Menu
        caterpillar.stop()
    }

    function beginRun() {
        score = 0
        levelEntryScore = 0
        lives = startingLives
        loadLevel(0)
    }

    function loadLevel(index) {
        caterpillar.stop()
        phase = GameScene.Loading
        levelIndex = index
        Qt.callLater(beginLevel)
    }

    function beginLevel() {
        if (phase !== GameScene.Loading || !level.ready)
            return

        level.resetApples()
        phase = GameScene.Playing
        viewport.forceActiveFocus()
        caterpillar.restart()
    }
}
