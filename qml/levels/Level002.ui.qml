import QtQuick
import "../components"

Item {
    width: 627
    height: 1056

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
        height: 1008

        Item {
            id: floorAreas
            anchors.fill: parent

            Rectangle {
                id: meadow
                color: "#233f31"
                anchors.fill: parent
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
                y: 1008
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
                y: 0
                width: 24
                height: 1008
                color: "#14251d"
                border.color: "#0077927a"
                border.width: 2

                Rectangle {
                    id: westEdge
                    width: 1
                    color: "#00ff87"
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                    anchors.rightMargin: 0
                    anchors.topMargin: 0
                    anchors.bottomMargin: 0
                }
            }

            Rectangle {
                id: eastWall
                x: 576
                y: 0
                width: 24
                height: 1008
                color: "#14251d"
                border.color: "#0077927a"
                border.width: 2

                Rectangle {
                    id: eastEdge
                    x: 0
                    width: 1
                    color: "#00ff87"
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                    anchors.topMargin: 0
                    anchors.bottomMargin: 0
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
                id: bigObstacle
                x: 360
                y: 576
                width: 96
                height: 96
                radius: 4
                color: "#b58458"
            }

            Rectangle {
                id: horizontalObstacle1
                x: 72
                y: 840
                width: 288
                height: 24
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: verticalObstacle1
                x: 312
                y: 576
                width: 24
                height: 96
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: horizontalObstacle
                x: 432
                y: 528
                width: 120
                height: 24
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: verticalObstacle2
                x: 120
                y: 264
                width: 24
                height: 72
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: horizontalObstacle3
                x: 48
                y: 648
                width: 96
                height: 24
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: horizontalObstacle4
                x: 288
                y: 336
                width: 120
                height: 24
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: horizontalObstacle2
                x: 48
                y: 96
                width: 120
                height: 24
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: smallObstacle3
                x: 456
                y: 936
                width: 24
                height: 24
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: bigObstacle1
                x: 408
                y: 168
                width: 96
                height: 96
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: smallObstacle1
                x: 480
                y: 768
                width: 24
                height: 24
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: smallObstacle2
                x: 120
                y: 936
                width: 24
                height: 24
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: smallObstacle
                x: 72
                y: 384
                width: 24
                height: 24
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: verticalObstacle3
                x: 48
                y: 648
                width: 24
                height: 72
                color: "#b58458"
                radius: 4
            }
        }

        Item {
            id: food
            anchors.fill: parent
            anchors.bottomMargin: 0

            Apple {
                x: 24
                y: 24
            }

            Apple {
                x: 336
                y: 936
            }

            Apple {
                x: 480
                y: 360
            }

            Apple {
                x: 240
                y: 720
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
                x: 336
                y: 432
            }

            Apple {
                x: 120
                y: 432
            }

            Apple {
                x: 336
                y: 600
            }

            Apple {
                x: 120
                y: 888
            }

            Apple {
                x: 552
                y: 600
            }

            Apple {
                x: 432
                y: 550
            }

            Apple {
                x: 72
                y: 672
            }
        }

        Text {
            id: spawnMarker
            x: 96
            y: 528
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
