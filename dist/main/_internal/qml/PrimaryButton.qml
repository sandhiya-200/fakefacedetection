import QtQuick 2.15
import QtQuick.Controls 2.15

Button {
    id: control
    property color baseColor: "#4A9DFF"
    property color textColor: "#F5F7FF"

    implicitWidth: 220
    implicitHeight: 48

    background: Rectangle {
        radius: 16
        border.width: 1
        border.color: control.down ? "#B0E8FF" : "#75D6FF"
        gradient: Gradient {
            GradientStop { position: 0.0; color: Qt.lighter(control.baseColor, control.down ? 0.95 : 1.1) }
            GradientStop { position: 1.0; color: Qt.darker(control.baseColor, control.down ? 1.2 : 1.05) }
        }
        opacity: control.enabled ? 0.95 : 0.45
    }

    contentItem: Text {
        text: control.text
        color: control.textColor
        font.pixelSize: 16
        font.bold: true
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }
}
