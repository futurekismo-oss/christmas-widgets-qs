// This code is a modification of https://github.com/soramanew/rainingkuru to fit
// the christmas snow falling asethic

import Quickshell
import QtQuick
import QtQuick.Particles

Variants {
    model: Quickshell.screens

    PanelWindow {
        id: win

        required property ShellScreen modelData

        screen: modelData
        color: "transparent"

        mask: Region {}

        anchors.top: true
        anchors.left: true
        anchors.bottom: true
        anchors.right: true

        ParticleSystem {
            anchors.fill: parent

            ImageParticle {
                groups: ["snow"]
                source: "qrc:///particleresources/fuzzydot.png"
                color: "#E6E8F0"
                z: -2
            }

            ImageParticle {
                groups: ["snow_1"]
                source: "qrc:///particleresources/glowdot.png"
                color: "#BAC2DE"
                colorVariation: 0.1
                z: -1
            }

            Emitter {
                group: "snow"

                anchors.bottom: parent.top
                anchors.left: parent.left
                anchors.right: parent.right

                emitRate: 250
                lifeSpan: 5000
                // lifeSpanVariation: 1000

                size: 1
                endSize: 5
                sizeVariation: 5

                velocity: AngleDirection {
                    angleVariation: 360
                    magnitude: 80
                    magnitudeVariation: 100
                }
            }

            Emitter {
                group: "snow_1"

                anchors.bottom: parent.top
                anchors.left: parent.left
                anchors.right: parent.right

                emitRate: 20
                lifeSpan: 5000
                lifeSpanVariation: 1000

                size: 1
                endSize: 20
                sizeVariation: 30

                velocity: AngleDirection {
                    angleVariation: 360
                    magnitude: 80
                    magnitudeVariation: 100
                }
            }

            Gravity {
                groups: ["snow"]
                magnitude: 100
            }

            Turbulence {
                groups: ["snow_1"]
                strength: 32
            }
        }
    }
}
