// This code is a modification of https://github.com/soramanew/rainingkuru to fit
// the christmas snow falling asethic

import Quickshell
import QtQuick
import QtQuick.Particles

Variants {
    model: Quickshell.screens

    Scope {
        id: scope

        required property ShellScreen modelData

        Snow {
            modelData: scope.modelData
        }

        SnowBank {
            modelData: scope.modelData
        }
        
        Santa {
            modelData: scope.modelData
        }
    }
}
