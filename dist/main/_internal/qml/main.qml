import QtQuick 2.15
import QtQuick.Controls 2.15

ApplicationWindow {
    id: window
    visible: true
    width: 1280
    height: 720
    minimumWidth: 1080
    minimumHeight: 640
    title: "FAKE FACE DETECTION"
    color: "#08111f"

    Image {
        anchors.fill: parent
        source: "../asserts/bg.jpg"
        fillMode: Image.PreserveAspectCrop
        opacity: 0.92
    }

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#B80A1224" }
            GradientStop { position: 0.45; color: "#7A11264A" }
            GradientStop { position: 1.0; color: "#C4060B16" }
        }
    }

    Rectangle {
        anchors.fill: parent
        color: "#2A9FB3FF"
        opacity: 0.08
    }

    StackView {
        id: stack
        anchors.fill: parent
        anchors.margins: 28
        initialItem: LoginPage {
            stackView: stack
        }
    }
}
