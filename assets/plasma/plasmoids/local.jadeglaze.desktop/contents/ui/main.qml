pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore
import org.kde.plasma.clock
import org.kde.plasma.workspace.calendar as PlasmaCalendar
import org.kde.ksysguard.sensors as Sensors

PlasmoidItem {
    id: root

    readonly property color ink: "#153e39"
    readonly property color muted: "#41645f"
    readonly property color accent: "#39796d"
    readonly property color rule: "#c2dacf"
    readonly property string timeText: Qt.formatTime(clock.dateTime, "HH:mm")
    readonly property string dateText: Qt.locale().toString(clock.dateTime, "dddd, d MMMM")
    readonly property bool cpuReady: cpu.status === Sensors.Sensor.Ready && cpu.value >= 0
    readonly property bool ramReady: used.status === Sensors.Sensor.Ready
                                      && total.status === Sensors.Sensor.Ready
                                      && used.value >= 0 && total.value > 0
    readonly property real ramFraction: ramReady ? Math.min(1, used.value / total.value) : 0
    readonly property bool storageReady: diskFree.status === Sensors.Sensor.Ready
                                         && diskUsed.status === Sensors.Sensor.Ready
                                         && diskTotal.status === Sensors.Sensor.Ready
                                         && diskFree.value >= 0 && diskUsed.value >= 0 && diskTotal.value > 0
                                         // Samples can arrive separately; reject startup zeros and allow brief skew.
                                         && Math.abs(diskFree.value + diskUsed.value - diskTotal.value) < diskTotal.value * 0.01
    readonly property real storageFraction: storageReady ? Math.max(0, Math.min(1, 1 - diskFree.value / diskTotal.value)) : 0

    Plasmoid.backgroundHints: PlasmaCore.Types.NoBackground
    preferredRepresentation: compactRepresentation
    toolTipMainText: Plasmoid.title
    toolTipSubText: Qt.locale().toString(clock.dateTime, "dddd, dd MMMM yyyy")

    Clock { id: clock }
    Sensors.Sensor { id: cpu; sensorId: "cpu/all/usage" }
    Sensors.Sensor { id: used; sensorId: "memory/physical/used" }
    Sensors.Sensor { id: total; sensorId: "memory/physical/total" }
    Sensors.Sensor { id: diskFree; sensorId: Plasmoid.configuration.volumeSensor + "/free" }
    Sensors.Sensor { id: diskUsed; sensorId: Plasmoid.configuration.volumeSensor + "/used" }
    Sensors.Sensor { id: diskTotal; sensorId: Plasmoid.configuration.volumeSensor + "/total" }

    component Meter: ColumnLayout {
        id: metric

        required property string label
        required property real fraction
        required property bool available
        required property string detail

        Layout.fillWidth: true
        spacing: 5

        RowLayout {
            Layout.fillWidth: true
            spacing: 4

            Text {
                Layout.fillWidth: true
                text: metric.label
                elide: Text.ElideRight
                color: root.muted
                font.pixelSize: 12
                font.weight: Font.DemiBold
            }

            Text {
                text: metric.available ? i18n("%1%", Math.round(metric.fraction * 100)) : "—"
                color: root.ink
                font.pixelSize: 15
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
                width: parent.width * metric.fraction
                height: parent.height
                radius: parent.radius
                color: root.accent
            }
        }

        Text {
            Layout.fillWidth: true
            text: metric.available ? metric.detail : i18n("Unavailable")
            elide: Text.ElideRight
            color: root.muted
            font.pixelSize: 11
        }
    }

    compactRepresentation: ColumnLayout {
        Layout.minimumWidth: 360
        Layout.minimumHeight: 190
        Layout.preferredWidth: 476
        Layout.preferredHeight: 204
        spacing: 16

        MouseArea {
            id: calendarButton

            Layout.fillWidth: true
            Layout.fillHeight: true
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            activeFocusOnTab: true
            Accessible.role: Accessible.Button
            Accessible.name: i18n("Open calendar")
            Accessible.description: `${root.timeText} · ${root.dateText}`
            Accessible.onPressAction: root.expanded = !root.expanded
            onClicked: root.expanded = !root.expanded
            Keys.onSpacePressed: root.expanded = !root.expanded
            Keys.onReturnPressed: root.expanded = !root.expanded

            Rectangle {
                anchors.fill: parent
                radius: 18
                color: "transparent"
                border.color: calendarButton.activeFocus ? root.accent : "transparent"
            }

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 16
                anchors.rightMargin: 16
                layoutDirection: Qt.RightToLeft
                spacing: 16

                Rectangle {
                    visible: calendarButton.width >= 410
                    Layout.preferredWidth: calendarLabel.implicitWidth + 28
                    Layout.preferredHeight: 32
                    radius: 16
                    color: calendarButton.containsMouse ? "#f4fbf7" : "#94f4fbf7"
                    border.color: root.rule
                    Accessible.ignored: true

                    Text {
                        id: calendarLabel
                        anchors.centerIn: parent
                        text: i18n("Calendar")
                        color: root.ink
                        font.pixelSize: 13
                        font.weight: Font.DemiBold
                    }
                }

                Item {
                    Layout.fillWidth: true
                }

                Rectangle {
                    id: dial

                    Layout.preferredWidth: 82
                    Layout.preferredHeight: 82
                    radius: width / 2
                    color: "#e7f4ee"
                    border.color: root.rule
                    Accessible.ignored: true

                    Repeater {
                        model: 12
                        Item {
                            id: tick
                            required property int index
                            anchors.fill: dial
                            rotation: index * 30
                            Rectangle {
                                anchors.horizontalCenter: parent.horizontalCenter
                                y: 7
                                width: 2
                                height: tick.index % 3 === 0 ? 7 : 2
                                radius: 1
                                color: root.accent
                            }
                        }
                    }

                    Item {
                        anchors.fill: parent
                        rotation: clock.dateTime.getHours() * 30 + clock.dateTime.getMinutes() / 2
                        Rectangle {
                            anchors.horizontalCenter: parent.horizontalCenter
                            y: 22
                            width: 3
                            height: 20
                            radius: 1.5
                            color: root.ink
                        }
                    }

                    Item {
                        anchors.fill: parent
                        rotation: clock.dateTime.getMinutes() * 6
                        Rectangle {
                            anchors.horizontalCenter: parent.horizontalCenter
                            y: 12
                            width: 2
                            height: 30
                            radius: 1
                            color: root.accent
                        }
                    }

                    Rectangle {
                        anchors.centerIn: parent
                        width: 5
                        height: 5
                        radius: 2.5
                        color: root.ink
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: false
                    spacing: 0
                    Text {
                        text: root.timeText
                        color: root.ink
                        font.pixelSize: 64
                        font.weight: Font.DemiBold
                    }
                    Text {
                        Layout.fillWidth: true
                        text: root.dateText
                        elide: Text.ElideRight
                        color: root.muted
                        font.pixelSize: 15
                    }
                }
            }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 74
            radius: 18
            color: "#f4fbf7"
            border.color: root.rule

            RowLayout {
                anchors.fill: parent
                anchors.margins: 15
                spacing: 18

                Meter {
                    Layout.preferredWidth: 92
                    label: i18n("CPU")
                    available: root.cpuReady
                    fraction: available ? Math.min(1, cpu.value / 100) : 0
                    detail: i18n("Total load")
                }

                Meter {
                    Layout.preferredWidth: 116
                    label: i18n("RAM")
                    available: root.ramReady
                    fraction: root.ramFraction
                    detail: i18n("%1 / %2", used.formattedValue, total.formattedValue)
                }

                Meter {
                    Layout.preferredWidth: 164
                    label: i18n("Storage")
                    available: root.storageReady
                    fraction: root.storageFraction
                    detail: i18n("%1 free of %2", diskFree.formattedValue, diskTotal.formattedValue)
                }
            }
        }
    }

    fullRepresentation: PlasmaCalendar.MonthView {
        Layout.minimumWidth: 360
        Layout.minimumHeight: 340
        readonly property var appletInterface: root
        today: clock.dateTime
    }
}
