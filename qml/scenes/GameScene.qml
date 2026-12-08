pragma ComponentBehavior: Bound

import QtQuick
import Felgo
import "../components"

Scene {
    id: gameScene

    readonly property int cellSize: 24

    Item {
        id: viewport
        anchors.fill: parent
        clip: true
        focus: true

        Component.onCompleted: forceActiveFocus()
        Keys.onLeftPressed: caterpillar.steer(-1, 0)
        Keys.onRightPressed: caterpillar.steer(1, 0)
        Keys.onUpPressed: caterpillar.steer(0, -1)
        Keys.onDownPressed: caterpillar.steer(0, 1)

        readonly property int firstColumn: Math.floor(-world.x / gameScene.cellSize)
        readonly property int firstRow: Math.floor(-world.y / gameScene.cellSize)
        readonly property int visibleColumns: Math.ceil(width / gameScene.cellSize) + 1
        readonly property int visibleRows: Math.ceil(height / gameScene.cellSize) + 1

        Item {
            id: world

            Repeater {
                model: viewport.visibleColumns * viewport.visibleRows

                delegate: Rectangle {
                    required property int index

                    readonly property int column: viewport.firstColumn + index % viewport.visibleColumns
                    readonly property int row: viewport.firstRow + Math.floor(index / viewport.visibleColumns)

                    x: column * gameScene.cellSize
                    y: row * gameScene.cellSize
                    width: gameScene.cellSize
                    height: gameScene.cellSize
                    color: (column + row) % 2 === 0 ? "#233f31" : "#294736"
                }
            }

            Caterpillar {
                id: caterpillar
                cellSize: gameScene.cellSize
                startHead: Qt.point(-1, 8)
                startDirection: Qt.point(1, 0)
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
}
