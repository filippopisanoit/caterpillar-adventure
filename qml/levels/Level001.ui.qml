import QtQuick
import "../components"

Item {
    width: 624
    height: 528

    property alias backdrop: backdrop
    property alias map: map
    property alias floorAreas: floorAreas
    property alias blockers: blockers
    property alias food: food
    property alias spawnMarker: spawnMarker

    Rectangle {
        id: backdrop
        anchors.fill: parent
        color: "#14251d"
    }

    Item {
        id: map
        x: 24
        y: 24
        width: 576
        height: 480

        Item {
            id: floorAreas
            anchors.fill: parent

            Rectangle {
                id: meadow
                width: 576
                height: 480
                color: "#233f31"
            }
        }

        Item {
            id: blockers
            anchors.fill: parent
            anchors.leftMargin: 0
            anchors.rightMargin: 0
            anchors.topMargin: 0
            anchors.bottomMargin: 0

            Rectangle {
                id: northWall
                x: -24
                y: -24
                width: 624
                height: 24
                color: "#14251d"
                border.color: "#0077927a"
                border.width: 2

                Rectangle {
                    id: northEdge
                    x: 23
                    y: 23
                    width: 578
                    height: 1
                    color: "#00ff87"
                }
            }

            Rectangle {
                id: southWall
                x: -24
                y: 480
                width: 624
                height: 24
                color: "#14251d"
                border.color: "#0077927a"
                border.width: 2

                Rectangle {
                    id: southEdge
                    x: 23
                    y: 0
                    width: 578
                    height: 1
                    color: "#00ff87"
                }
            }

            Rectangle {
                id: westWall
                x: -24
                width: 24
                height: 480
                color: "#14251d"
                border.color: "#0077927a"
                border.width: 2

                Rectangle {
                    id: westEdge
                    x: 23
                    y: 0
                    width: 1
                    height: 480
                    color: "#00ff87"
                }
            }

            Rectangle {
                id: eastWall
                x: 576
                width: 24
                height: 480
                color: "#14251d"
                border.color: "#0077927a"
                border.width: 2

                Rectangle {
                    id: eastEdge
                    x: 0
                    y: 0
                    width: 1
                    height: 480
                    color: "#00ff87"
                }
            }

            Rectangle {
                id: verticalObstacle
                x: 288
                y: 120
                width: 24
                height: 72
                radius: 4
                color: "#b58458"
            }

            Rectangle {
                id: horizontalObstacle
                x: 408
                y: 312
                width: 72
                height: 24
                radius: 4
                color: "#b58458"
            }

            Rectangle {
                id: horizontalObstacle1
                x: 96
                y: 384
                width: 120
                height: 24
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: verticalObstacle1
                x: 24
                y: 336
                width: 24
                height: 96
                color: "#b58458"
                radius: 4
            }
        }

        Item {
            id: food
            anchors.fill: parent

            Apple {
                x: 120
                y: 96
            }

            Apple {
                x: 336
                y: 264
            }

            Apple {
                x: 480
                y: 360
            }

            Apple {
                x: 216
                y: 312
            }

            Apple {
                x: 336
                y: 24
            }

            Apple {
                x: 480
                y: 96
            }

            Apple {
                x: 24
                y: 264
            }

            Apple {
                x: 120
                y: 432
            }
        }

        Text {
            id: spawnMarker
            x: 96
            y: 216
            width: 24
            height: 24
            rotation: 0
            text: "\u25b6"
            color: "#a3d66b"
            font.pixelSize: 20
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
        }
    }
}
