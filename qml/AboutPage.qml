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
        anchors.fill: parent
        anchors.margins: 18

        Column {
            anchors.fill: parent
            anchors.margins: 28
            spacing: 14

            Text {
                text: "About This Project"
                color: theme.textPrimary
                font.pixelSize: 30
                font.bold: true
            }

            Text {
                text: "FAKE FACE DETECTION is a PyQt6 desktop application built for a final-year project presentation."
                color: theme.textSecondary
                font.pixelSize: 16
                wrapMode: Text.WordWrap
                width: parent.width
            }

            Repeater {
                model: [
                    "Image-based face screening with visual annotations",
                    "Webcam review mode for live demo sessions",
                    "User login, registration, and password recovery",
                    "Detection history tracking for project reporting",
                    "Feedback collection through the rating screen"
                ]

                delegate: Text {
                    required property string modelData
                    width: parent ? parent.width : 0
                    text: "\u2022  " + modelData
                    color: theme.textPrimary
                    font.pixelSize: 16
                    wrapMode: Text.WordWrap
                }
            }

            Rectangle {
                width: parent.width
                height: 1
                color: theme.lineSoft
                opacity: 0.4
            }

            Text {
                text: "Technology Stack"
                color: theme.textPrimary
                font.pixelSize: 22
                font.bold: true
            }

            Text {
                text: "Python, PyQt6, QML, OpenCV, JSON-based local storage."
                color: theme.textSecondary
                font.pixelSize: 16
                wrapMode: Text.WordWrap
                width: parent.width
            }

            Text {
                text: "Use this page in your final demo to explain the workflow, backend tools, and the value of face verification in digital safety."
                color: theme.textSecondary
                font.pixelSize: 15
                wrapMode: Text.WordWrap
                width: parent.width
            }

            Item { width: 1; height: 8 }

            RowLayout {
                width: parent.width
                spacing: 12

                PrimaryButton {
                    width: 180
                    text: "Back"
                    baseColor: "#31425D"
                    onClicked: goBack()
                }

                PrimaryButton {
                    width: 180
                    text: "Log Out"
                    baseColor: "#6A3D4C"
                    onClicked: logoutToLogin()
                }
            }
        }
    }
}
