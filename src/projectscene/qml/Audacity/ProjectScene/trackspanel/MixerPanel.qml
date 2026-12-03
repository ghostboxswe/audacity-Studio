/*
* Audacity Studio
*/
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import Muse.Ui
import Muse.UiComponents

import Audacity.ProjectScene
import "audio"

Item {
    id: root

    property alias tracksModel: tracksModel

    readonly property int stripWidth: 72

    PanelTracksListModel {
        id: tracksModel
    }

    Component.onCompleted: {
        tracksModel.load()
    }

    Rectangle {
        anchors.fill: parent
        color: ui.theme.backgroundPrimaryColor
    }

    Flickable {
        id: flickable

        anchors.fill: parent
        anchors.leftMargin: 8
        anchors.rightMargin: 8
        anchors.topMargin: 6
        anchors.bottomMargin: 6
        contentWidth: stripsRow.width
        contentHeight: height
        clip: true
        flickableDirection: Flickable.HorizontalFlick
        boundsBehavior: Flickable.StopAtBounds

        Row {
            id: stripsRow

            spacing: 6
            height: flickable.height

            Repeater {
                model: tracksModel

                delegate: Item {
                    id: strip

                    required property int index
                    required property var itemData

                    readonly property var item: itemData
                    readonly property bool isAudioTrack: item && item.trackType !== TrackType.LABEL

                    width: root.stripWidth
                    height: stripsRow.height
                    visible: isAudioTrack

                    Rectangle {
                        anchors.fill: parent
                        radius: 4
                        color: ui.theme.backgroundSecondaryColor
                        border.color: ui.theme.borderColor
                        border.width: 1

                        Column {
                            anchors.fill: parent
                            anchors.margins: 4
                            spacing: 4

                            // Track name + color bar
                            Item {
                                width: parent.width
                                height: 34

                                Rectangle {
                                    anchors.left: parent.left
                                    anchors.top: parent.top
                                    anchors.bottom: parent.bottom
                                    width: 4
                                    radius: 2
                                    color: strip.item ? strip.item.trackColor : ui.theme.accentColor
                                }

                                Text {
                                    anchors.left: parent.left
                                    anchors.leftMargin: 8
                                    anchors.right: parent.right
                                    anchors.verticalCenter: parent.verticalCenter
                                    text: strip.item ? strip.item.title : ""
                                    color: ui.theme.textColor
                                    font.pixelSize: 11
                                    elide: Text.ElideRight
                                    maximumLineCount: 2
                                    wrapMode: Text.WordWrap
                                }
                            }

                            // Vertical volume fader
                            Item {
                                width: parent.width
                                height: parent.height - 34 - 40 - 30

                                StyledSlider {
                                    id: fader

                                    anchors.fill: parent
                                    vertical: true
                                    from: -60.0
                                    to: 12.0
                                    value: strip.item ? strip.item.volumeLevel : 0.0

                                    onValueChanged: {
                                        if (strip.item) {
                                            strip.item.setVolumeLevel(value, false)
                                        }
                                    }

                                    onPressedChanged: {
                                        if (!pressed && strip.item) {
                                            strip.item.setVolumeLevel(value, true)
                                        }
                                    }
                                }
                            }

                            // Pan knob
                            PanKnob {
                                anchors.horizontalCenter: parent.horizontalCenter
                                width: 44
                                height: 44
                                value: strip.item ? strip.item.pan : 0

                                onNewPanRequested: function (newValue, completed) {
                                    if (strip.item) {
                                        strip.item.setPan(newValue, completed)
                                    }
                                }
                            }

                            // Mute / Solo
                            Row {
                                anchors.horizontalCenter: parent.horizontalCenter
                                spacing: 6

                                FlatButton {
                                    id: muteButton

                                    width: 30
                                    height: 24
                                    padding: 0
                                    checked: strip.item ? strip.item.muted : false
                                    onCheckedChanged: {
                                        if (strip.item) {
                                            strip.item.muted = checked
                                        }
                                    }

                                    background: Rectangle {
                                        radius: 4
                                        color: muteButton.checked ? ui.theme.accentColor
                                            : (muteButton.hovered ? ui.theme.backgroundHoverColor : ui.theme.backgroundTertiaryColor)
                                    }

                                    contentItem: Text {
                                        text: "M"
                                        color: muteButton.checked ? "white" : ui.theme.textColor
                                        font.bold: true
                                        font.pixelSize: 11
                                        horizontalAlignment: Text.AlignHCenter
                                        verticalAlignment: Text.AlignVCenter
                                    }
                                }

                                FlatButton {
                                    id: soloButton

                                    width: 30
                                    height: 24
                                    padding: 0
                                    checked: strip.item ? strip.item.solo : false
                                    onCheckedChanged: {
                                        if (strip.item) {
                                            strip.item.solo = checked
                                        }
                                    }

                                    background: Rectangle {
                                        radius: 4
                                        color: soloButton.checked ? ui.theme.accentColor
                                            : (soloButton.hovered ? ui.theme.backgroundHoverColor : ui.theme.backgroundTertiaryColor)
                                    }

                                    contentItem: Text {
                                        text: "S"
                                        color: soloButton.checked ? "white" : ui.theme.textColor
                                        font.bold: true
                                        font.pixelSize: 11
                                        horizontalAlignment: Text.AlignHCenter
                                        verticalAlignment: Text.AlignVCenter
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }

        Text {
            anchors.centerIn: parent
            visible: tracksModel.count === 0
            text: qsTrc("projectscene", "No tracks")
            color: ui.theme.textSecondaryColor
        }
    }
}
