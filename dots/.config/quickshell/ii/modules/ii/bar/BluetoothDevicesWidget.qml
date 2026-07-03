import qs.modules.common
import qs.modules.common.functions
import qs.modules.common.widgets
import qs.services
import QtQuick
import QtQuick.Layouts

MouseArea {
    id: root
    property bool vertical: false

    readonly property var activeDevices: BluetoothStatus.connectedDevices
    property int deviceIndex: 0
    readonly property var primaryDevice: activeDevices.length > 0 ? activeDevices[deviceIndex % activeDevices.length] : null
    readonly property bool hasDevices: activeDevices.length > 0

    Connections {
        target: BluetoothStatus
        function onConnectedDevicesChanged() {
            if (typeof rootItem !== "undefined")
                rootItem.toggleVisible(BluetoothStatus.connectedDevices.length > 0)
        }
    }

    Component.onCompleted: {
        if (typeof rootItem !== "undefined")
            rootItem.toggleVisible(hasDevices)
    }

    implicitWidth: chip.implicitWidth
    implicitHeight: Appearance.sizes.baseBarHeight

    

    hoverEnabled: !Config.options.bar.tooltips.clickToShow

    // Cycle through devices on click
    onClicked: {
        if (activeDevices.length > 1) {
            deviceIndex = (deviceIndex + 1) % activeDevices.length
        }
    }

    // Reset index if device list changes
    onActiveDevicesChanged: {
        if (deviceIndex >= activeDevices.length) {
            deviceIndex = 0
        }
    }

    property bool activated: root.hasDevices

    // Chip container - background is now handled dynamically by BarComponent
    Item {
        id: chip
        anchors.centerIn: parent
        implicitWidth: layout.implicitWidth + 28
        implicitHeight: Appearance.sizes.baseBarHeight - 6

        RowLayout {
            id: layout
            anchors.centerIn: parent
            spacing: 6

            ClippedFilledCircularProgress {
                id: batteryCircProg
                Layout.alignment: Qt.AlignVCenter
                lineWidth: Appearance.rounding.unsharpen
                value: root.primaryDevice && root.primaryDevice.batteryAvailable ? root.primaryDevice.battery : 0
                implicitSize: Appearance.font.pixelSize.larger + 4
                colPrimary: root.primaryDevice && root.primaryDevice.battery <= 0.15 ? Appearance.m3colors.m3error : Appearance.colors.colPrimary
                accountForLightBleeding: true
                enableAnimation: true
                visible: true

                Item {
                    anchors.centerIn: parent
                    width: batteryCircProg.implicitSize
                    height: batteryCircProg.implicitSize
                    
                    MaterialSymbol {
                        anchors.centerIn: parent
                        font.weight: Font.DemiBold
                        fill: 1
                        text: root.hasDevices ? Icons.getBluetoothDeviceMaterialSymbol(root.primaryDevice.icon) : "bluetooth_disabled"
                        iconSize: Appearance.font.pixelSize.normal
                        color: root.hasDevices ? Appearance.colors.colPrimary : Appearance.colors.colOnSurfaceVariant
                    }
                }
            }

            // Device name (only visible when connected)
            StyledText {
                visible: root.hasDevices
                text: root.primaryDevice ? root.primaryDevice.name : ""
                font.pixelSize: Appearance.font.pixelSize.normal
                font.family: Appearance.font.family.main
                color: "white"
                Layout.maximumWidth: 60
                elide: Text.ElideRight
            }
        }
    }

    Loader {
        id: popupLoader
        source: Config.options.bar.bluetoothDevicesLayout === "expressive" ? "ExpressiveBluetoothDevicesPopup.qml" : "BluetoothDevicesPopup.qml"
        onLoaded: {
            item.hoverTarget = root;
        }
    }
}
