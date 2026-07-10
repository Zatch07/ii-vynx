pragma ComponentBehavior: Bound

import qs.modules.common
import qs.modules.common.widgets
import qs.services
import Quickshell
import QtQuick
import QtQuick.Layouts
import "../cards"

MouseArea {
    id: root
    property bool vertical: false
    property bool hovered: false
    implicitWidth: vertical ? Appearance.sizes.verticalBarWidth : (rowLoader.item?.implicitWidth ?? 0) + 6
    implicitHeight: vertical ? (colLoader.item?.implicitHeight - 1 ?? 0) : Appearance.sizes.barHeight

    acceptedButtons: Qt.LeftButton | Qt.RightButton
    hoverEnabled: !Config.options.bar.tooltips.clickToShow

    onPressed: {
        if (mouse.button === Qt.RightButton) {
            Weather.getData();
            Quickshell.execDetached(["notify-send", 
                Translation.tr("Weather"), 
                Translation.tr("Refreshing (manually triggered)")
                , "-a", "Shell"
            ])
            mouse.accepted = false
        }
    }

    // Horizontal layout
    Loader {
        id: rowLoader
        active: !root.vertical
        visible: active
        anchors.centerIn: parent
        sourceComponent: rowMaterial

        Component {
            id: rowMaterial
            Rectangle {
                id: pill
                color: "transparent"
                radius: Appearance.rounding.full
                implicitHeight: 32
                implicitWidth: pillRow.implicitWidth + 4 + 4 

                RowLayout {
                    id: pillRow
                    anchors.centerIn: parent
                    spacing: 6

                    StyledText {
                        font.pixelSize: Appearance.font.pixelSize.small
                        color: Appearance.colors.colOnLayer1
                        text: Weather.data?.temp ?? "--°"
                        Layout.alignment: Qt.AlignVCenter
                        leftPadding: 5
                    }

                    Rectangle {
                        width: 25
                        height: 25
                        radius: height / 2
                        color: Appearance.colors.colPrimary

                        MaterialSymbol {
                            anchors.centerIn: parent
                            fill: 0
                            text: Icons.getWeatherIcon(Weather.data.wCode) ?? "cloud"
                            iconSize: Appearance.font.pixelSize.normal
                            color: Appearance.colors.colOnPrimary
                        }
                    }
                }
            }
        }
    }

    // Vertical layout
    Loader {
        id: colLoader
        active: root.vertical
        visible: active
        anchors.centerIn: parent
        sourceComponent: colMaterial

        Component {
            id: colMaterial
            Rectangle {
                color: "transparent"
                radius: Appearance.rounding.full
                implicitWidth: 36
                implicitHeight: pillCol.implicitHeight + 10

                ColumnLayout {
                    id: pillCol
                    anchors.centerIn: parent
                    spacing: 3

                    StyledText {
                        font.pixelSize: Appearance.font.pixelSize.small
                        color: Appearance.colors.colOnLayer1
                        text: (Weather.data?.temp ?? "--°").replace(/[CF]$/, "")
                        Layout.alignment: Qt.AlignHCenter
                        Layout.topMargin: 3
                    }

                    Rectangle {
                        width: 25
                        height: 25
                        radius: height / 2
                        color: Appearance.colors.colPrimary
                        Layout.alignment: Qt.AlignHCenter

                        MaterialSymbol {
                            anchors.centerIn: parent
                            fill: 0
                            text: Icons.getWeatherIcon(Weather.data.wCode) ?? "cloud"
                            iconSize: Appearance.font.pixelSize.normal
                            color: Appearance.colors.colOnPrimary
                        }
                    }
                }
            }
        }
    }

    WeatherPopup {
        compact: Config.options.bar.tooltips.compactPopups
        hoverTarget: root
    }
}
