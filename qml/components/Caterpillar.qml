pragma ComponentBehavior: Bound

import QtQuick
import Felgo

Item {
    id: caterpillar

    required property real cellSize
    required property point startHead
    required property point startDirection
    required property var canEnterCell

    readonly property int initialLength: 3
    readonly property real headScale: 1.3
    readonly property real bodyScale: 1.2
    readonly property real collisionRadius: cellSize * 0.45

    property point direction: startDirection
    property point queuedDirection: startDirection
    property var cells: startingCells()
    property var previousCells: cells
    property real progress: 0
    property bool blocked: false
    readonly property point headCenter: cellCenter(previousCells[0], cells[0])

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

    function stop() {
        stepAnimation.stop()
    }

    function restart() {
        stop()
        direction = startDirection
        queuedDirection = startDirection
        cells = startingCells()
        previousCells = cells
        progress = 0
        blocked = false
        advance()
    }

    function advance() {
        const oldCells = cells
        const head = oldCells[0]
        const nextHead = Qt.point(head.x + queuedDirection.x, head.y + queuedDirection.y)
        if (!canEnterCell(nextHead)) {
            blocked = true
            return
        }

        direction = queuedDirection
        const nextCells = [nextHead]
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

        delegate: EntityBase {
            required property int index

            readonly property point center: caterpillar.cellCenter(
                                                caterpillar.previousCells[index],
                                                caterpillar.cells[index])

            x: center.x - width / 2
            y: center.y - height / 2
            z: index === 0 ? 1 : 0
            width: caterpillar.cellSize * (index === 0 ? caterpillar.headScale : caterpillar.bodyScale)
            height: width
            entityType: "caterpillarSegment"

            Rectangle {
                anchors.fill: parent
                radius: width / 2
                color: index === 0 ? "#a3d66b" : "#6eaf53"
            }

            CircleCollider {
                anchors.centerIn: parent
                radius: caterpillar.collisionRadius
                collisionTestingOnlyMode: true
            }
        }
    }
}
