/*
* Audacity Studio
*/
#pragma once

#include "uicomponents/qml/Muse/UiComponents/abstracttoolbarmodel.h"

#include <QtQml/qqmlregistration.h>

namespace au::appshell {
class WindowsTogglesToolBarModel : public muse::uicomponents::AbstractToolBarModel
{
    Q_OBJECT
    QML_ELEMENT

public:
    Q_INVOKABLE void load() override;

private:
    bool m_loaded = false;
};
}
