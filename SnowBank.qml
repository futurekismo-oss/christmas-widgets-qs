import Quickshell
import QtQuick

PanelWindow {
    required property var modelData
    screen: modelData

    color: "transparent"
    exclusionMode: ExclusionMode.Ignore
    aboveWindows: false

    anchors {
        bottom: true
        left: true
        right: true
    }
    implicitHeight: snowCanvas.maxSnowbankHeight + 20

    Canvas {
        id: snowCanvas
        anchors.fill: parent

        property int snowbankHeight: 0
        readonly property int maxSnowbankHeight: 150
        property bool startAccumulating: false
        property bool decreasing: false

        // Written by Gemini
        function surfaceY(x) {
            const h = Math.max(0, Math.min(snowbankHeight, maxSnowbankHeight));
            const nx = Math.max(0, Math.min(1, x / Math.max(width, 1)));
            const y0 = height - h * 0.5;
            const yPeak = height - h;
            const yCtrl = height - h * 0.85;

            if (nx <= 0.5) {
                const t = nx / 0.5;
                const u = 1 - t;
                return u * u * y0 + 2 * u * t * yCtrl + t * t * yPeak;
            }
            const t = (nx - 0.5) / 0.5;
            const u = 1 - t;
            return u * u * yPeak + 2 * u * t * yCtrl + t * t * y0;
        }

        onSnowbankHeightChanged: requestPaint()
        onWidthChanged: requestPaint()
        onHeightChanged: requestPaint()

        onPaint: {
            const ctx = getContext("2d");
            const h = Math.max(0, Math.min(snowbankHeight, maxSnowbankHeight));

            ctx.clearRect(0, 0, width, height);
            ctx.fillStyle = "#E6E8F0";

            ctx.beginPath();
            ctx.moveTo(0, height);
            ctx.lineTo(0, height - h * 0.5);
            ctx.quadraticCurveTo(width * 0.25, height - h * 0.85, width * 0.5, height - h);
            ctx.quadraticCurveTo(width * 0.75, height - h * 0.85, width, height - h * 0.5);
            ctx.lineTo(width, height);
            ctx.closePath();
            ctx.fill();
        }
    }

    Timer {
        interval: 500
        running: snowCanvas.snowbankHeight <= snowCanvas.maxSnowbankHeight && snowCanvas.startAccumulating
        repeat: true
        onTriggered: snowCanvas.snowbankHeight += 1
    }

    Timer {
        interval: 2500
        repeat: false
        running: true
        onTriggered: snowCanvas.startAccumulating = true
    }

    MouseArea {
        id: shakeArea
        anchors.fill: parent
        hoverEnabled: true
        property real lastX: -1
        property int dir: 0
        property var turns: []

        onExited: {
            lastX = -1;
            dir = 0;
            turns = [];
        }

        onPositionChanged: mouse => {
            const now = Date.now();
            const dx = mouse.x - lastX;

            if (lastX >= 0 && Math.abs(dx) < 8)
                return;

            if (lastX >= 0) {
                const direction = Math.sign(dx);

                if (direction !== 0 && dir !== 0 && direction !== dir)
                    turns.push(now);

                if (direction !== 0)
                    dir = direction;
            }

            lastX = mouse.x;
            turns = turns.filter(t => now - t < 1500);

            if (turns.length >= 3) {
                snowCanvas.snowbankHeight = Math.max(0, snowCanvas.snowbankHeight - 15);
                turns = [];
            }
        }

        Image {
            source: "./snowplow.png"
            width: 64
            height: 64

            visible: shakeArea.containsMouse

            readonly property real sinkOffset: 52
            readonly property real centerX: Math.max(width / 2, Math.min(shakeArea.width - width / 2, shakeArea.mouseX))

            x: centerX - width / 2
            y: Math.min(snowCanvas.surfaceY(centerX) - height + sinkOffset, shakeArea.height - height)
            mirror: shakeArea.dir < 0
            rotation: shakeArea.dir * 5

            Behavior on rotation {
                NumberAnimation {
                    duration: 120
                }
            }
        }
    }
}
