import Quickshell
import QtQuick
import QtQuick.Particles

Variants {
    model: Quickshell.screens

    PanelWindow {
        id: win
    }

    required property ShellScreen modelData

    screen: modelData
    color: "transparent"
    
}
