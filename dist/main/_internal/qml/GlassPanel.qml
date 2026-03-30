import QtQuick 2.15

Rectangle {
    color: "#26FFFFFF"
    radius: 28
    border.width: 1
    border.color: "#4DE4ECFF"

    Rectangle {
        anchors.fill: parent
        anchors.margins: 1
        radius: parent.radius - 1
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#26FFFFFF" }
            GradientStop { position: 1.0; color: "#141B2B" }
        }
    }
}
