pragma ComponentBehavior: Bound

import QtQuick

Item {
    id: caterpillar

    required property real cellSize
    required property int columns
    required property int rows
    required property point startHead
    required property point startDirection

    readonly property int initialLength: 3
    readonly property real headScale: 1.3
    readonly property real bodyScale: 1.2

    property point direction: startDirection
    property point queuedDirection: startDirection
    property var cells: startingCells()
    property var previousCells: cells
    property real progress: 0

    clip: true
    Component.onCompleted: advance()

    function startingCells() {
        const positions = []
        for (let index = 0; index < initialLength; ++index) {
            positions.push(Qt.point(startHead.x - index * startDirection.x,
                                    startHead.y - index * startDirection.y))
        }
        return positions
    }

    function steer(columnStep, rowStep) {
        if (columnStep !== -direction.x || rowStep !== -direction.y)
            queuedDirection = Qt.point(columnStep, rowStep)
    }

    function advance() {
        const oldCells = cells
        const head = oldCells[0]
        direction = queuedDirection
        const nextCells = [Qt.point(head.x + direction.x, head.y + direction.y)]
        for (let index = 1; index < oldCells.length; ++index)
            nextCells.push(oldCells[index - 1])

        previousCells = oldCells
        cells = nextCells
        stepAnimation.start()
    }

    function wrappedCenter(from, to, span) {
        const center = from + (to - from) * progress + 0.5
        return (((center % span) + span) % span) * cellSize
    }

    NumberAnimation {
        id: stepAnimation
        target: caterpillar
        property: "progress"
        from: 0
        to: 1
        duration: 180
        onFinished: caterpillar.advance()
    }

    Repeater {
        model: caterpillar.initialLength

        delegate: Item {
            id: segment
            required property int index

            readonly property point fromCell: caterpillar.previousCells[index]
            readonly property point toCell: caterpillar.cells[index]
            readonly property real centerX: caterpillar.wrappedCenter(fromCell.x, toCell.x, caterpillar.columns)
            readonly property real centerY: caterpillar.wrappedCenter(fromCell.y, toCell.y, caterpillar.rows)
            readonly property real diameter: caterpillar.cellSize
                                             * (index === 0 ? caterpillar.headScale : caterpillar.bodyScale)

            z: index === 0 ? 1 : 0

            // Draw the part of a segment that wraps onto the opposite edge.
            Repeater {
                model: 4

                delegate: Rectangle {
                    required property int index

                    readonly property real boardWidth: caterpillar.columns * caterpillar.cellSize
                    readonly property real boardHeight: caterpillar.rows * caterpillar.cellSize
                    readonly property real offsetX: segment.centerX < boardWidth / 2 ? boardWidth : -boardWidth
                    readonly property real offsetY: segment.centerY < boardHeight / 2 ? boardHeight : -boardHeight

                    x: segment.centerX - width / 2 + (index % 2 === 1 ? offsetX : 0)
                    y: segment.centerY - height / 2 + (index >= 2 ? offsetY : 0)
                    width: segment.diameter
                    height: width
                    radius: width / 2
                    color: segment.index === 0 ? "#a3d66b" : "#6eaf53"
                    visible: x < boardWidth && x + width > 0 && y < boardHeight && y + height > 0
                }
            }
        }
    }
}
