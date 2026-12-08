pragma ComponentBehavior: Bound

import QtQuick

Item {
    id: caterpillar

    required property real cellSize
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
    readonly property point headCenter: cellCenter(previousCells[0], cells[0])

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

    function cellCenter(fromCell, toCell) {
        return Qt.point((fromCell.x + (toCell.x - fromCell.x) * progress + 0.5) * cellSize,
                        (fromCell.y + (toCell.y - fromCell.y) * progress + 0.5) * cellSize)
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

        delegate: Rectangle {
            required property int index

            readonly property point center: caterpillar.cellCenter(
                                                caterpillar.previousCells[index],
                                                caterpillar.cells[index])

            x: center.x - width / 2
            y: center.y - height / 2
            z: index === 0 ? 1 : 0
            width: caterpillar.cellSize * (index === 0 ? caterpillar.headScale : caterpillar.bodyScale)
            height: width
            radius: width / 2
            color: index === 0 ? "#a3d66b" : "#6eaf53"
        }
    }
}
