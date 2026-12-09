pragma ComponentBehavior: Bound

import QtQuick
import Felgo

Item {
    id: caterpillar

    required property real cellSize
    required property point startHead
    required property point startDirection
    required property var canEnterCell
    required property var hasApple
    property bool movementEnabled: true

    signal arrived(point cell)

    readonly property int initialLength: 3
    readonly property real headScale: 1.3
    readonly property real bodyScale: 1.2
    readonly property real collisionRadius: cellSize * 0.45

    property point direction: startDirection
    property point queuedDirection: startDirection
    property var cells: startingCells()
    property var previousCells: cells
    property real progress: 0
    property int waveStep: -1
    readonly property int wavePeriodInSteps: 3
    readonly property real waveDelayPerSegment: 0.25
    readonly property real waveAmplitude: 0.10
    property bool blocked: false
    property bool approachingApple: false
    readonly property real mouthOpening: approachingApple && stepAnimation.running
                                         ? Math.sin(Math.PI * Math.pow(progress, 1.8)) : 0
    readonly property point headCenter: cellCenter(previousCells[0], cells[0])

    Component.onCompleted: {
        for (let index = 0; index < initialLength; ++index)
            segments.append({ "segmentIndex": index })
    }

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
        if (segments.count > initialLength)
            segments.remove(initialLength, segments.count - initialLength)

        direction = startDirection
        queuedDirection = startDirection
        cells = startingCells()
        previousCells = cells
        progress = 0
        waveStep = -1
        blocked = false
        advance()
    }

    function grow() {
        const tail = previousCells[previousCells.length - 1]
        previousCells = previousCells.concat([tail])
        cells = cells.concat([tail])
        segments.append({ "segmentIndex": segments.count })
    }

    function advance() {
        if (!movementEnabled)
            return

        const oldCells = cells
        const head = oldCells[0]
        const nextHead = Qt.point(head.x + queuedDirection.x, head.y + queuedDirection.y)
        const willGrow = hasApple(nextHead)
        // The current tail cell is freed on this step unless the caterpillar grows.
        const occupiedBody = oldCells.slice(1, willGrow ? oldCells.length : -1)
        const hitsBody = occupiedBody.some(cell => cell.x === nextHead.x && cell.y === nextHead.y)
        if (hitsBody || !canEnterCell(nextHead)) {
            blocked = true
            return
        }

        approachingApple = willGrow
        direction = queuedDirection
        const nextCells = [nextHead]
        for (let index = 1; index < oldCells.length; ++index)
            nextCells.push(oldCells[index - 1])

        previousCells = oldCells
        cells = nextCells
        waveStep = (waveStep + 1) % wavePeriodInSteps
        stepAnimation.start()
    }

    function segmentScale(segmentIndex) {
        if (!stepAnimation.running)
            return 1

        const phase = (waveStep + progress) / wavePeriodInSteps
                      - segmentIndex * waveDelayPerSegment
        return 1 + waveAmplitude * Math.sin(2 * Math.PI * phase)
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
        onFinished: {
            caterpillar.arrived(caterpillar.cells[0])
            caterpillar.advance()
        }
    }

    ListModel {
        id: segments
    }

    Repeater {
        model: segments

        delegate: EntityBase {
            required property int segmentIndex

            // A delegate pending removal can briefly outlive its cell after a restart.
            readonly property point destination: caterpillar.cells[segmentIndex] ?? caterpillar.cells[0]
            readonly property point origin: caterpillar.previousCells[segmentIndex] ?? destination
            readonly property point center: caterpillar.cellCenter(origin, destination)
            visible: segmentIndex < caterpillar.cells.length

            x: center.x - width / 2
            y: center.y - height / 2
            z: segmentIndex === 0 ? 1 : 0
            width: caterpillar.cellSize * (segmentIndex === 0 ? caterpillar.headScale : caterpillar.bodyScale)
            height: width
            entityType: "caterpillarSegment"

            Rectangle {
                anchors.fill: parent
                radius: width / 2
                scale: caterpillar.segmentScale(segmentIndex)
                color: segmentIndex === 0 ? "#a3d66b" : "#6eaf53"

                Loader {
                    anchors.fill: parent
                    active: segmentIndex === 0

                    sourceComponent: Item {
                        id: face

                        rotation: Math.atan2(caterpillar.direction.y, caterpillar.direction.x) * 180 / Math.PI

                        Rectangle {
                            id: mouth

                            readonly property real opening: caterpillar.mouthOpening

                            x: face.width * 0.88 - width / 2
                            y: (face.height - height) / 2
                            width: face.width * (0.13 + 0.10 * opening)
                            height: face.height * (0.045 + 0.17 * opening)
                            radius: height / 2
                            color: "#283321"

                            Rectangle {
                                anchors.horizontalCenter: parent.horizontalCenter
                                anchors.bottom: parent.bottom
                                anchors.bottomMargin: parent.height * 0.12
                                width: parent.width * 0.54
                                height: parent.height * 0.35
                                radius: height / 2
                                color: "#e68178"
                                opacity: mouth.opening
                            }
                        }

                        Repeater {
                            model: 2

                            delegate: Item {
                                required property int index

                                anchors.fill: parent

                                Rectangle {
                                    x: face.width * 0.62
                                    y: face.height * (index === 0 ? 0.23 : 0.72)
                                    width: face.width * 0.43
                                    height: face.height * 0.065
                                    radius: height / 2
                                    color: "#31512a"
                                    transformOrigin: Item.Left
                                    rotation: index === 0 ? -28 : 28

                                    Rectangle {
                                        anchors.verticalCenter: parent.verticalCenter
                                        anchors.right: parent.right
                                        width: face.width * 0.13
                                        height: width
                                        radius: width / 2
                                        color: "#31512a"
                                    }
                                }

                                Rectangle {
                                    x: face.width * 0.59
                                    y: face.height * (index === 0 ? 0.25 : 0.52)
                                    width: face.width * 0.23
                                    height: width
                                    radius: width / 2
                                    color: "#fff8df"

                                    Rectangle {
                                        anchors.verticalCenter: parent.verticalCenter
                                        anchors.right: parent.right
                                        anchors.rightMargin: parent.width * 0.13
                                        width: parent.width * 0.52
                                        height: width
                                        radius: width / 2
                                        color: "#202d20"
                                    }
                                }
                            }
                        }
                    }
                }
            }

            CircleCollider {
                anchors.centerIn: parent
                radius: caterpillar.collisionRadius
                collisionTestingOnlyMode: true
            }
        }
    }
}
