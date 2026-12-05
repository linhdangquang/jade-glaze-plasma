import QtQuick
import org.kde.kirigami as Kirigami

Rectangle {
    id: root

    property int stage: 1
    readonly property real scaleFactor: Math.max(.72, Math.min(1.45, Math.min(width / 1100, height / 620)))
    color: "#e7f4ee"

    Image {
        anchors.fill: parent
        source: "wallpaper.svg"
        fillMode: Image.PreserveAspectCrop
    }

    Column {
        x: Math.round(root.width * .155)
        y: Math.round(root.height * .44 - height / 2)
        spacing: Math.round(17 * root.scaleFactor)

        Image {
            width: Math.round(62 * root.scaleFactor)
            height: width
            source: "jade-mark.svg"
        }

        Text {
            text: Qt.locale("en_US").toString(new Date(), "MMM d, yyyy")
            color: "#153e39"
            font.pixelSize: Math.round(49 * root.scaleFactor)
            font.weight: Font.DemiBold
            textFormat: Text.PlainText
        }

        Rectangle {
            id: progress

            width: Math.round(92 * root.scaleFactor)
            height: Math.max(2, Math.round(3 * root.scaleFactor))
            radius: height / 2
            color: "#adc9bd"

            Rectangle {
                width: progress.width * Math.max(.12, Math.min(1, (root.stage - 1) / 4))
                height: parent.height
                radius: parent.radius
                color: "#2f7065"

                Behavior on width {
                    NumberAnimation {
                        duration: Math.min(180, Kirigami.Units.longDuration)
                        easing.type: Easing.OutCubic
                    }
                }
            }
        }
    }
}
