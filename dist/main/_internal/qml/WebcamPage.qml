import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Item {
    property var stackView
    property string currentUser: backend.getCurrentUser()

    AppTheme { id: theme }

    function goBack() {
        stackView.replace(Qt.resolvedUrl("HomePage.qml"), {
            stackView: stackView,
            currentUser: currentUser
        })
    }

    function logoutToLogin() {
        backend.logout()
        stackView.replace(Qt.resolvedUrl("LoginPage.qml"), { stackView: stackView })
    }

    GlassPanel {
        anchors.centerIn: parent
        width: Math.min(parent.width * 0.72, 860)
        height: Math.min(parent.height * 0.8, 560)

        Column {
            anchors.fill: parent
            anchors.margins: 32
            spacing: 18

            Text {
                text: "Webcam Detection"
                color: theme.textPrimary
                font.pixelSize: 30
                font.bold: true
            }

            Text {
                text: "Start the webcam to detect faces in live video. The result is shown directly on the webcam window, and the session summary stays here after closing."
                color: theme.textSecondary
                font.pixelSize: 15
                wrapMode: Text.WordWrap
                width: parent.width
            }

            Rectangle {
                width: parent.width
                height: 220
                radius: 24
                color: "#162235"
                border.width: 1
                border.color: "#45627F"

                Column {
                    anchors.centerIn: parent
                    spacing: 12

                    Rectangle {
                        width: 78
                        height: 78
                        radius: 24
                        color: "#2C7BE5"
                        opacity: 0.9
                    }

                    Text {
                        text: "Live Face Scan"
                        color: theme.textPrimary
                        font.pixelSize: 24
                        font.bold: true
                        anchors.horizontalCenter: parent.horizontalCenter
                    }

                    Text {
                        text: "Press Esc in the webcam window to end the session safely."
                        color: theme.textSecondary
                        font.pixelSize: 14
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                }
            }

            RowLayout {
                width: parent.width
                spacing: 12

                PrimaryButton {
                    Layout.fillWidth: true
                    text: "Start Webcam"
                    onClicked: backend.startWebcam()
                }

                PrimaryButton {
                    Layout.fillWidth: true
                    text: "Back"
                    baseColor: "#31425D"
                    onClicked: goBack()
                }

                PrimaryButton {
                    Layout.fillWidth: true
                    text: "Log Out"
                    baseColor: "#6A3D4C"
                    onClicked: logoutToLogin()
                }
            }

            Label {
                id: webcamStatus
                width: parent.width
                color: theme.textSecondary
                wrapMode: Text.WordWrap
                text: "Status: ready"
            }
        }
    }

    Connections {
        target: backend

        function onWebcamResult(ok, message) {
            webcamStatus.text = "Status: " + message
            webcamStatus.color = ok ? theme.success : theme.danger
        }
    }
}
