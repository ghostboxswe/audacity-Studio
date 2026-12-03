/*
* Audacity Studio
*/
#include "windowstogglestoolbarmodel.h"

#include "uicomponents/qml/Muse/UiComponents/toolbaritem.h"

#include "appshell/appshellcommands.h"

using namespace au::appshell;
using namespace muse::uicomponents;
using namespace muse::rcommand;

void WindowsTogglesToolBarModel::load()
{
    if (m_loaded) {
        return;
    }

    ToolBarItemList items;
    for (const Command& command : {
             APP_TOGGLE_TRANSPORT_TOOLBAR_COMMAND,
             APP_TOGGLE_TRACKS_PANEL_COMMAND,
             APP_TOGGLE_HISTORY_PANEL_COMMAND,
             APP_TOGGLE_MACRO_MANAGER_PANEL_COMMAND,
             APP_TOGGLE_MIXER_PANEL_COMMAND,
             APP_TOGGLE_STATUSBAR_COMMAND
         }) {
        ToolBarItem* item = makeItem(command);
        item->setShowTitle(true);
        items << item;
    }

    setItems(items);

    AbstractToolBarModel::load();

    m_loaded = true;
}
