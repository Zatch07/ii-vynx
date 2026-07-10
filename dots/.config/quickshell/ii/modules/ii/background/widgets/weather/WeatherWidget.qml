import QtQuick
import Qt5Compat.GraphicalEffects
import QtQuick.Layouts
import qs
import qs.services
import qs.modules.common
import qs.modules.common.functions
import qs.modules.common.widgets
import qs.modules.common.widgets.widgetCanvas
import qs.modules.ii.background.widgets

AbstractBackgroundWidget {
    id: root
    configEntryName: "weather"

    property real widgetWidth: 420
    property real widgetHeight: 70
    property real shapeSize: 50

    implicitHeight: card.implicitHeight
    implicitWidth: card.implicitWidth

    Rectangle {
        id: card
        implicitWidth: root.widgetWidth
        implicitHeight: root.widgetHeight
        radius: Appearance.rounding?.verylarge ?? 30
        color: Appearance.colors.colPrimaryContainer

        StyledRectangularShadow {
            target: card
            z: -2
        }

        Item {
            id: animatedBorder
            anchors.fill: parent
            anchors.margins: -4
            z: -1
            visible: Config.options.background.widgets.weather.animatedBorder

            ConicalGradient {
                anchors.centerIn: parent
                width: Math.max(parent.width, parent.height) * 2
                height: width
                angle: 0
                gradient: Gradient {
                    GradientStop { position: 0.00; color: "transparent" }
                    GradientStop { position: 0.25; color: "transparent" }
                    GradientStop { position: 0.45; color: Appearance.colors.colPrimary }
                    GradientStop { position: 0.50; color: "transparent" }
                    GradientStop { position: 0.75; color: "transparent" }
                    GradientStop { position: 0.95; color: Appearance.colors.colTertiary }
                    GradientStop { position: 1.00; color: "transparent" }
                }
                RotationAnimation on angle {
                    from: 0
                    to: 360
                    duration: 3000
                    loops: Animation.Infinite
                }
            }

            layer.enabled: true
            layer.effect: OpacityMask {
                maskSource: Rectangle {
                    width: animatedBorder.width
                    height: animatedBorder.height
                    radius: card.radius + 4
                    color: "transparent"
                    border.width: 4
                    border.color: "white"
                }
            }
        }

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 12
            anchors.rightMargin: 16
            spacing: 12

            RowLayout {
                Layout.alignment: Qt.AlignVCenter
                spacing: 10

                MaterialShapeWrappedMaterialSymbol {
                    shape: MaterialShape.Shape.Cookie12Sided
                    color: Appearance.colors.colPrimary
                    colSymbol: Appearance.colors.colOnPrimary
                    text: Icons.getWeatherIcon(Weather.data.wCode) ?? "cloud"
                    iconSize: 24
                    fill: 1
                    padding: 10
                    implicitWidth: root.shapeSize
                    implicitHeight: root.shapeSize
                }
                ColumnLayout {
                    Layout.topMargin: -3
                    Layout.alignment: Qt.AlignVCenter
                    spacing: 2
                    Layout.rightMargin: 8

                    StyledText {
                        text: Weather.data?.temp ?? "--°"
                        font {
                            pixelSize: 32
                            family: Appearance.font.family.expressive
                            weight: Font.Medium
                        }
                        color: Appearance.colors.colPrimary
                    }
                    StyledText {
                        Layout.topMargin: -5
                        Layout.leftMargin: 2
                        text: Weather.data?.city ?? "--"
                        font.pixelSize: Appearance.font.pixelSize.normal
                        font.weight: Font.DemiBold
                        color: Appearance.colors.colOnPrimaryContainer
                        elide: Text.ElideRight
                    }
                }
            }

            Item { Layout.fillWidth: true }

            ColumnLayout {
                Layout.alignment: Qt.AlignVCenter
                spacing: 3
                Layout.rightMargin: 8

                StyledText {
                    Layout.alignment: Qt.AlignRight
                    text: Weather.data?.description ?? ""
                    font.pixelSize: Appearance.font.pixelSize.normal
                    font.weight: Font.DemiBold
                    color: Appearance.colors.colOnPrimaryContainer
                    elide: Text.ElideRight
                }

                RowLayout {
                    Layout.alignment: Qt.AlignRight
                    spacing: 8

                    RowLayout {
                        spacing: 2
                        MaterialSymbol {
                            iconSize: Appearance.font.pixelSize.smaller
                            text: "humidity_mid"
                            color: Appearance.colors.colOnPrimaryContainer
                            opacity: 0.6
                        }
                        StyledText {
                            text: Weather.data?.humidity ?? "--"
                            font.pixelSize: Appearance.font.pixelSize.smaller
                            color: Appearance.colors.colOnPrimaryContainer
                            opacity: 0.6
                        }
                    }

                    RowLayout {
                        spacing: 2
                        MaterialSymbol {
                            iconSize: Appearance.font.pixelSize.smaller
                            text: "air"
                            color: Appearance.colors.colOnPrimaryContainer
                            opacity: 0.6
                        }
                        StyledText {
                            text: Weather.data?.wind ?? "--"
                            font.pixelSize: Appearance.font.pixelSize.smaller
                            color: Appearance.colors.colOnPrimaryContainer
                            opacity: 0.6
                        }
                    }
                }
            }
        }
    }
}