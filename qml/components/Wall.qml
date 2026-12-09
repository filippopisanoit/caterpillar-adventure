import QtQuick
import Felgo

EntityBase {
    id: wall

    property color surfaceColor: "#14251d"
    property color outlineColor: "#77927a"
    property real outlineWidth: 2
    property real surfaceMargin: 0
    property real surfaceRadius: 0

    entityType: "levelBlocker"

    Rectangle {
        anchors.fill: parent
        anchors.margins: wall.surfaceMargin
        color: wall.surfaceColor
        border.color: wall.outlineColor
        border.width: wall.outlineWidth
        radius: wall.surfaceRadius
    }

    BoxCollider {
        anchors.fill: parent
        bodyType: Body.Static
    }
}
