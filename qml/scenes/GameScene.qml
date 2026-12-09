pragma ComponentBehavior: Bound

import QtQuick
import QtMultimedia
import Felgo
import "../components"

Scene {
    id: gameScene

    property int levelNumber: 1

    readonly property int cellSize: 24
    readonly property bool validLevelNumber: levelNumber >= 1 && levelNumber <= 999
    property bool splashFinished: false
    property bool levelCompleted: false

    onLevelNumberChanged: {
        if (caterpillar)
            caterpillar.stop()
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
        focus: true

        Component.onCompleted: forceActiveFocus()
        Keys.onLeftPressed: caterpillar.steer(-1, 0)
        Keys.onRightPressed: caterpillar.steer(1, 0)
        Keys.onUpPressed: caterpillar.steer(0, -1)
        Keys.onDownPressed: caterpillar.steer(0, 1)
        Keys.onPressed: event => {
            if (event.key === Qt.Key_R && (caterpillar.blocked || gameScene.levelCompleted)) {
                gameScene.restartLevel()
                event.accepted = true
            }
        }

        Item {
            id: world

            PhysicsWorld {
                id: physicsWorld
                gravity: Qt.point(0, 0)
                debugDrawVisible: false
            }

            Level {
                id: level
                layoutSource: gameScene.validLevelNumber
                              ? Qt.resolvedUrl("../levels/Level" + String(gameScene.levelNumber).padStart(3, "0") + ".ui.qml")
                              : ""
                onLoaded: Qt.callLater(gameScene.restartLevel)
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
                movementEnabled: level.ready && !gameScene.levelCompleted
                z: 1

                onArrived: cell => {
                    if (level.collectApple(cell)) {
                        biteSound.play()
                        caterpillar.grow()
                        gameScene.levelCompleted = level.applesRemaining === 0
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
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: 16
            visible: level.loadFailed || !gameScene.validLevelNumber || (level.ready && (caterpillar.blocked || gameScene.levelCompleted))
            color: "white"
            style: Text.Outline
            styleColor: "#14251d"
            text: level.loadFailed || !gameScene.validLevelNumber
                  ? qsTr("Unable to load level %1").arg(gameScene.levelNumber)
                  : (gameScene.levelCompleted ? qsTr("Level complete! Press R to replay")
                                              : qsTr("Press R to restart"))
        }
    }

    function startGame() {
        splashFinished = true
        Qt.callLater(restartLevel)
    }

    function restartLevel() {
        if (!splashFinished || !level.ready)
            return

        level.resetApples()
        levelCompleted = false
        viewport.forceActiveFocus()
        caterpillar.restart()
    }
}
