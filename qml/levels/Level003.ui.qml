import QtQuick
import "../components"

Item {
    width: 1200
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

            Rectangle {
                id: meadow1
                x: 576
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
                id: bigObstacle3
                x: 168
                y: 144
                width: 96
                height: 96
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: bigObstacle4
                x: 192
                y: 384
                width: 96
                height: 96
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: northWall
                x: 0
                y: -24
                width: 1152
                height: 24
                color: "#14251d"
                border.color: "#0077927a"
                border.width: 2

                Rectangle {
                    id: northEdge
                    height: 1
                    color: "#00ff87"
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.bottom: parent.bottom
                    anchors.leftMargin: -1
                    anchors.rightMargin: -1
                    anchors.bottomMargin: 0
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
                y: 504
                width: 24
                height: 504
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
                y: 96
                width: 24
                height: 96
                radius: 4
                color: "#b58458"
            }

            Rectangle {
                id: bigObstacle
                x: 360
                y: 576
                width: 72
                height: 96
                radius: 4
                color: "#b58458"
            }

            Rectangle {
                id: horizontalObstacle1
                x: 48
                y: 840
                width: 312
                height: 24
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: verticalObstacle1
                x: 312
                y: 528
                width: 24
                height: 144
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: horizontalObstacle
                x: 312
                y: 528
                width: 240
                height: 24
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: verticalObstacle2
                x: 120
                y: 96
                width: 24
                height: 240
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
                width: 264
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
                x: 744
                y: 120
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
                height: 168
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: southWall1
                x: 576
                y: 480
                width: 576
                height: 24
                color: "#14251d"
                border.color: "#0077927a"
                border.width: 2
                Rectangle {
                    id: southEdge1
                    height: 1
                    color: "#00ff87"
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.leftMargin: 0
                    anchors.rightMargin: 0
                    anchors.topMargin: 0
                }

                Rectangle {
                    id: southEdge2
                    width: 1
                    color: "#00ff87"
                    anchors.left: parent.left
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                    anchors.leftMargin: 0
                    anchors.topMargin: 0
                    anchors.bottomMargin: 0
                }
            }

            Rectangle {
                id: eastWall1
                x: 1152
                y: 0
                width: 24
                height: 480
                color: "#14251d"
                border.color: "#0077927a"
                border.width: 2
                Rectangle {
                    id: eastEdge1
                    width: 1
                    color: "#00ff87"
                    anchors.left: parent.left
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                    anchors.leftMargin: 0
                    anchors.topMargin: 0
                    anchors.bottomMargin: -1
                }
            }

            Rectangle {
                id: verticalObstacle4
                x: 864
                y: 0
                width: 24
                height: 192
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: horizontalObstacle5
                x: 984
                y: 312
                width: 168
                height: 24
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: horizontalObstacle6
                x: 672
                y: 384
                width: 120
                height: 24
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: verticalObstacle5
                x: 504
                y: 168
                width: 24
                height: 96
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: verticalObstacle6
                x: 528
                y: 528
                width: 24
                height: 144
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: bigObstacle2
                x: 456
                y: 576
                width: 48
                height: 96
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: smallObstacle4
                x: 312
                y: 696
                width: 24
                height: 24
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: smallObstacle5
                x: 360
                y: 696
                width: 24
                height: 24
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: horizontalObstacle7
                x: 48
                y: 792
                width: 312
                height: 24
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: horizontalObstacle8
                x: 552
                y: 168
                width: 120
                height: 24
                color: "#b58458"
                radius: 4
            }

            Rectangle {
                id: verticalObstacle7
                x: 1008
                y: 96
                width: 24
                height: 96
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
                y: 552
            }

            Apple {
                x: 72
                y: 672
            }

            Apple {
                x: 696
                y: 96
            }

            Apple {
                x: 912
                y: 264
            }

            Apple {
                x: 1056
                y: 360
            }

            Apple {
                x: 792
                y: 312
            }

            Apple {
                x: 912
                y: 24
            }

            Apple {
                x: 1056
                y: 96
            }

            Apple {
                x: 600
                y: 264
            }

            Apple {
                x: 696
                y: 432
            }

            Apple {
                x: 936
                y: 384
            }

            Apple {
                x: 1056
                y: 168
            }

            Apple {
                x: 408
                y: 216
            }

            Apple {
                x: 192
                y: 120
            }

            Apple {
                x: 288
                y: 360
            }

            Apple {
                x: 168
                y: 816
            }

            Apple {
                x: 24
                y: 840
            }

            Apple {
                x: 96
                y: 120
            }
        }

        Text {
            id: spawnMarker
            x: 552
            y: 312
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
