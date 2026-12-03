/*
* Audacity Studio
*/
import QtQuick

import Muse.UiComponents

import Audacity.AppShell

StyledToolBarView {
    id: root

    navigationPanel.name: "WindowsTogglesToolBar"
    navigationPanel.accessible.name: qsTrc("appshell", "Window toggles")

    spacing: 2
    rowHeight: 28

    model: WindowsTogglesToolBarModel {}

    sourceComponentCallback: function (type) {
        switch (type) {
        case ToolBarItemType.ACTION:
            return controlComp
        }

        return null
    }

    Component {
        id: controlComp

        StyledToolBarItem {
            navigation.panel: root.navigationPanel
        }
    }
}
