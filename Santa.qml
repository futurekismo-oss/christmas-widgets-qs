import Quickshell
import QtQuick

PanelWindow {
    id: win

    required property var modelData
    screen: modelData

    color: "transparent"

    // Only Santa captures clicks; falling presents let clicks pass through
    mask: Region {
        item: santa
    }

    anchors.top: true
    anchors.left: true
    anchors.bottom: true
    anchors.right: true

    property real santaSpeed: 350
    property real startX: -santa.width
    property real endX: win.width + santa.width

    ListModel {
        id: presentModel
    }

    Repeater {
        model: presentModel

        delegate: Image {
            id: present
            source: "./present.png"
            width: sourceSize.width * 0.1
            height: sourceSize.height * 0.1
            fillMode: Image.PreserveAspectFit

            x: model.dropX - width / 2
            y: model.dropY - height / 2
            rotation: model.startRot
            scale: 0.2
            opacity: 1.0

            ParallelAnimation {
                running: true

                NumberAnimation {
                    target: present
                    property: "scale"
                    to: 1.0
                    duration: 250
                    easing.type: Easing.OutBack
                }

                NumberAnimation {
                    target: present
                    property: "y"
                    to: win.height + 50
                    duration: 1800
                    easing.type: Easing.InQuad
                }

                NumberAnimation {
                    target: present
                    property: "rotation"
                    to: present.rotation + (Math.random() > 0.5 ? 140 : -140)
                    duration: 1800
                    easing.type: Easing.Linear
                }

                SequentialAnimation {
                    PauseAnimation {
                        duration: 1800
                    }
                    ScriptAction {
                        script: {
                            if (index >= 0 && index < presentModel.count)
                                presentModel.remove(index);
                        }
                    }
                }
            }
        }
    }

    Image {
        id: santa
        source: "./santa.png"
        width: sourceSize.width * 0.35
        height: sourceSize.height * 0.35
        fillMode: Image.PreserveAspectFit
        visible: false
        rotation: 10
        x: win.startX
        y: win.height / 4

        SequentialAnimation on rotation {
            loops: Animation.Infinite
            running: santa.visible

            NumberAnimation {
                to: 16
                duration: 450
                easing.type: Easing.InOutSine
            }

            NumberAnimation {
                to: 4
                duration: 450
                easing.type: Easing.InOutSine
            }
        }

        MouseArea {
            anchors.fill: parent
            onClicked: {
                presentModel.append({
                    dropX: santa.x + santa.width / 2,
                    dropY: santa.y + santa.height / 2,
                    startRot: (Math.random() - 0.5) * 30
                });
            }
        }
    }

    SequentialAnimation {
        loops: Animation.Infinite
        running: win.width > 0

        PauseAnimation {
            duration: 2000
        }

        ScriptAction {
            script: {
                let randomY = Math.floor(Math.random() * 451);
                santa.y = randomY;
            }
        }

        PropertyAction {
            target: santa
            property: "x"
            value: win.startX
        }

        PropertyAction {
            target: santa
            property: "rotation"
            value: 10
        }

        PropertyAction {
            target: santa
            property: "visible"
            value: true
        }

        NumberAnimation {
            target: santa
            property: "x"
            to: win.endX
            duration: win.santaSpeed > 0 ? ((win.endX - win.startX) / win.santaSpeed) * 1000 : 1000
            easing.type: Easing.Linear
        }

        PropertyAction {
            target: santa
            property: "visible"
            value: false
        }
    }
}
