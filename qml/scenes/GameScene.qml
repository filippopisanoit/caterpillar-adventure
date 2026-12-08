pragma ComponentBehavior: Bound

import QtQuick
import Felgo
import "../components"

Scene {
    id: gameScene

    readonly property int columns: 12
    readonly property int rows: 16
    readonly property int cellSize: 24

    Rectangle {
        id: board

        focus: true
        Component.onCompleted: forceActiveFocus()
        Keys.onLeftPressed: caterpillar.steer(-1, 0)
        Keys.onRightPressed: caterpillar.steer(1, 0)
        Keys.onUpPressed: caterpillar.steer(0, -1)
        Keys.onDownPressed: caterpillar.steer(0, 1)
        anchors.centerIn: parent
        width: gameScene.columns * gameScene.cellSize
        height: gameScene.rows * gameScene.cellSize

        Grid {
            anchors.fill: parent
            columns: gameScene.columns

            Repeater {
                model: gameScene.columns * gameScene.rows

                delegate: Rectangle {
                    required property int index

                    width: gameScene.cellSize
                    height: gameScene.cellSize
                    color: (index % gameScene.columns + Math.floor(index / gameScene.columns)) % 2 === 0
                           ? "#233f31" : "#294736"
                }
            }
        }

        Caterpillar {
            id: caterpillar
            anchors.fill: parent
            cellSize: gameScene.cellSize
            columns: gameScene.columns
            rows: gameScene.rows
            startHead: Qt.point(-1, 8)
            startDirection: Qt.point(1, 0)
        }
    }
}
