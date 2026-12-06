pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore
import org.kde.kirigami as Kirigami

PlasmoidItem {
    id: root

    readonly property color ink: "#153e39"
    readonly property color muted: "#41645f"
    readonly property color rule: "#c2dacf"
    readonly property string url: "https://api.open-meteo.com/v1/forecast?latitude=" + Plasmoid.configuration.latitude
                                        + "&longitude=" + Plasmoid.configuration.longitude
                                        + "&current=temperature_2m,weather_code&daily=temperature_2m_max,temperature_2m_min,sunrise,sunset&forecast_days=1&timezone=auto"

    property real temperature: NaN
    property int code: -1
    property string errorText: ""
    property string updatedText: ""
    property string rangeText: ""
    property string sunText: ""

    readonly property string condition: {
        if (code < 0) return "";
        if (code === 0) return i18n("Clear sky");
        if (code <= 2) return i18n("Partly cloudy");
        if (code === 3) return i18n("Overcast");
        if (code <= 48) return i18n("Fog");
        if (code <= 57) return i18n("Drizzle");
        if (code <= 67) return i18n("Rain");
        if (code <= 77) return i18n("Snow");
        if (code <= 82) return i18n("Showers");
        if (code <= 86) return i18n("Snow showers");
        return i18n("Thunderstorm");
    }
    readonly property string iconSource: {
        if (code < 0) return "weather-none-available";
        if (code === 0) return "weather-clear";
        if (code <= 2) return "weather-few-clouds";
        if (code === 3) return "weather-clouds";
        if (code <= 48) return "weather-fog";
        if (code <= 57) return "weather-showers-scattered";
        if (code <= 67) return "weather-showers";
        if (code <= 77) return "weather-snow";
        if (code <= 82) return "weather-showers";
        if (code <= 86) return "weather-snow";
        return "weather-storm";
    }

    function refresh() {
        const request = new XMLHttpRequest();
        request.onreadystatechange = function () {
            if (request.readyState !== XMLHttpRequest.DONE) return;
            if (request.status !== 200) {
                root.errorText = i18n("Weather unavailable");
                return;
            }
            try {
                const data = JSON.parse(request.responseText);
                const current = data.current;
                const daily = data.daily;
                root.temperature = current.temperature_2m;
                root.code = current.weather_code;
                if (daily && daily.temperature_2m_max && daily.temperature_2m_max.length > 0) {
                    root.rangeText = Math.round(daily.temperature_2m_min[0]) + "° / " + Math.round(daily.temperature_2m_max[0]) + "°";
                }
                if (daily && daily.sunrise && daily.sunrise.length > 0) {
                    root.sunText = i18n("Sunrise %1 · Sunset %2",
                        Qt.formatTime(new Date(daily.sunrise[0]), "HH:mm"),
                        Qt.formatTime(new Date(daily.sunset[0]), "HH:mm"));
                }
                root.errorText = "";
                root.updatedText = Qt.formatTime(new Date(), "HH:mm");
            } catch (error) {
                root.errorText = i18n("Weather unavailable");
            }
        };
        request.open("GET", root.url);
        request.send();
    }

    Timer {
        interval: 30 * 60 * 1000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: root.refresh()
    }

    Plasmoid.backgroundHints: PlasmaCore.Types.NoBackground
    preferredRepresentation: fullRepresentation
    toolTipMainText: i18n("Weather · %1", Plasmoid.configuration.place)
    toolTipSubText: isNaN(temperature) ? errorText : i18n("%1°C, %2", Math.round(temperature), condition)

    fullRepresentation: Rectangle {
        Layout.minimumWidth: 300
        Layout.minimumHeight: 128
        Layout.preferredWidth: 384
        Layout.preferredHeight: 132
        radius: 18
        color: "#eef4fbf7"
        border.color: root.rule

        RowLayout {
            anchors.fill: parent
            anchors.margins: 16
            spacing: 14

            Kirigami.Icon {
                source: root.iconSource
                Layout.preferredWidth: 54
                Layout.preferredHeight: 54
                color: root.ink
            }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 2

                RowLayout {
                    Layout.fillWidth: true

                    Text {
                        Layout.fillWidth: true
                        text: i18n("Weather")
                        color: root.muted
                        font.pixelSize: 12
                        font.weight: Font.DemiBold
                    }
                    Text {
                        visible: root.updatedText.length > 0
                        text: root.updatedText
                        color: root.muted
                        font.pixelSize: 11
                    }
                }

                Text {
                    text: isNaN(root.temperature) ? "—" : Math.round(root.temperature) + "°"
                    color: root.ink
                    font.pixelSize: 40
                    font.weight: Font.DemiBold
                }

                Text {
                    Layout.fillWidth: true
                    text: root.errorText.length > 0 ? root.errorText : root.condition
                    elide: Text.ElideRight
                    color: root.muted
                    font.pixelSize: 13
                }

                Text {
                    Layout.fillWidth: true
                    text: root.rangeText.length > 0
                          ? root.rangeText + " · " + Plasmoid.configuration.place
                          : Plasmoid.configuration.place
                    elide: Text.ElideRight
                    color: root.muted
                    font.pixelSize: 11
                }

                Text {
                    Layout.fillWidth: true
                    visible: root.sunText.length > 0
                    text: root.sunText
                    elide: Text.ElideRight
                    color: root.muted
                    font.pixelSize: 11
                }
            }
        }
    }
}
