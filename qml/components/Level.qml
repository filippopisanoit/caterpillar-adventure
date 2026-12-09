pragma ComponentBehavior: Bound

import QtQuick

Item {
    id: level

    required property real cellSize
    required property rect visibleArea
    required property url layoutSource

    signal loaded()

    property var apples: []
    readonly property int applesRemaining: apples.length

    readonly property Item layout: layoutLoader.item
    readonly property bool ready: !!(layout && layout.map && layout.floorAreas
                                      && layout.blockers && layout.spawnMarker && layout.backdrop)
    readonly property bool loadFailed: layoutLoader.status === Loader.Error || (!!layout && !ready)

    readonly property int firstColumn: Math.floor(visibleArea.x / cellSize)
    readonly property int firstRow: Math.floor(visibleArea.y / cellSize)
    readonly property int visibleColumns: Math.ceil(visibleArea.width / cellSize) + 1
    readonly property int visibleRows: Math.ceil(visibleArea.height / cellSize) + 1

    readonly property point startHead: ready ? Qt.point(
        Math.floor((layout.spawnMarker.x + layout.spawnMarker.width / 2) / cellSize),
        Math.floor((layout.spawnMarker.y + layout.spawnMarker.height / 2) / cellSize)) : Qt.point(0, 0)
    readonly property int startQuarterTurn: ready ? Math.round(layout.spawnMarker.rotation / 90) : 0
    readonly property point startDirection: Qt.point(Math.round(Math.cos(startQuarterTurn * Math.PI / 2)),
                                                     Math.round(Math.sin(startQuarterTurn * Math.PI / 2)))

    function resetApples() {
        apples = ready && layout.food ? Array.from(layout.food.children) : []
        for (const apple of apples)
            apple.visible = true
    }

    function appleIndexAt(cell) {
        return apples.findIndex(apple =>
            Math.floor((layout.food.x + apple.x + apple.width / 2) / cellSize) === cell.x
            && Math.floor((layout.food.y + apple.y + apple.height / 2) / cellSize) === cell.y)
    }

    function hasApple(cell) {
        return appleIndexAt(cell) !== -1
    }

    function collectApple(cell) {
        const index = appleIndexAt(cell)
        if (index < 0)
            return false

        apples[index].visible = false
        apples = apples.filter((apple, appleIndex) => appleIndex !== index)
        return true
    }

    function containsCell(column, row) {
        if (!ready)
            return false

        const x = (column + 0.5) * cellSize - layout.floorAreas.x
        const y = (row + 0.5) * cellSize - layout.floorAreas.y
        return Array.from(layout.floorAreas.children).some(area => x >= area.x && x < area.x + area.width
                                                                    && y >= area.y && y < area.y + area.height)
    }

    Repeater {
        model: level.visibleColumns * level.visibleRows

        delegate: Rectangle {
            required property int index

            readonly property int column: level.firstColumn + index % level.visibleColumns
            readonly property int row: level.firstRow + Math.floor(index / level.visibleColumns)

            x: column * level.cellSize
            y: row * level.cellSize
            width: level.cellSize
            height: width
            visible: level.containsCell(column, row)
            color: (column + row) % 2 === 0 ? "#233f31" : "#294736"
        }
    }

    Repeater {
        model: level.ready ? level.layout.blockers.children : null

        delegate: Wall {
            required property Item modelData

            x: level.layout.blockers.x + modelData.x
            y: level.layout.blockers.y + modelData.y
            width: modelData.width
            height: modelData.height
            surfaceColor: "transparent"
            outlineWidth: 0
        }
    }

    Loader {
        id: layoutLoader
        source: level.layoutSource
        x: level.ready ? -level.layout.map.x : 0
        y: level.ready ? -level.layout.map.y : 0
        z: 1
        visible: level.ready

        onLoaded: {
            if (!level.ready)
                return

            item.floorAreas.visible = false
            item.spawnMarker.visible = false
            item.backdrop.visible = false
            level.loaded()
        }
    }
}
