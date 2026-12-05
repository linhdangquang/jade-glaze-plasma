pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore
import org.kde.ksysguard.sensors as Sensors

PlasmoidItem {
    id: root

    readonly property color ink: "#153e39"
    readonly property color muted: "#41645f"
    readonly property color accent: "#2f7065"
    readonly property color rule: "#c2dacf"
    readonly property bool ready: free.status === Sensors.Sensor.Ready
                                  && used.status === Sensors.Sensor.Ready
                                  && total.status === Sensors.Sensor.Ready
                                  && free.value >= 0 && used.value >= 0 && total.value > 0
                                  // Samples can arrive separately; reject startup zeros and allow brief sampling skew.
                                  && Math.abs(free.value + used.value - total.value) < total.value * 0.01
    readonly property real fraction: ready ? Math.max(0, Math.min(1, 1 - free.value / total.value)) : 0
    readonly property string usedText: ready ? i18n("%1% used", Math.round(fraction * 100)) : ""
    readonly property string freeText: ready ? i18n("%1 free of %2", free.formattedValue, total.formattedValue)
                                             : i18n("Storage data unavailable")

    Plasmoid.backgroundHints: PlasmaCore.Types.NoBackground
    preferredRepresentation: fullRepresentation
    toolTipMainText: Plasmoid.title
    toolTipSubText: freeText

    Sensors.Sensor { id: free; sensorId: Plasmoid.configuration.volumeSensor + "/free" }
    Sensors.Sensor { id: used; sensorId: Plasmoid.configuration.volumeSensor + "/used" }
    Sensors.Sensor { id: total; sensorId: Plasmoid.configuration.volumeSensor + "/total" }

    fullRepresentation: Rectangle {
        Layout.minimumWidth: 244
        Layout.minimumHeight: 82
        Layout.preferredWidth: 384
        Layout.preferredHeight: 92
        radius: 18
        color: "#f4fbf7"
        border.color: root.rule

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 14
            spacing: 5

            RowLayout {
                spacing: 12

                Text {
                    Layout.fillWidth: true
                    text: i18n("Storage")
                    elide: Text.ElideRight
                    color: root.ink
                    font.pixelSize: 15
                    font.weight: Font.DemiBold
                }

                Text {
                    visible: root.ready
                    text: root.usedText
                    color: root.ink
                    font.pixelSize: 13
                    font.weight: Font.DemiBold
                }
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 4
                radius: 2
                color: root.rule
                Accessible.ignored: true

                Rectangle {
                    width: parent.width * root.fraction
                    height: parent.height
                    radius: parent.radius
                    color: root.accent
                }
            }

            Text {
                Layout.fillWidth: true
                text: root.freeText
                elide: Text.ElideRight
                color: root.muted
                font.pixelSize: 12
            }
        }
    }
}
