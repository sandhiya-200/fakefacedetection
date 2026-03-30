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
        width: Math.min(parent.width * 0.66, 780)
        height: Math.min(parent.height * 0.74, 520)

        Column {
            anchors.fill: parent
            anchors.margins: 30
            spacing: 16

            Text {
                text: "Rate This Project"
                color: theme.textPrimary
                font.pixelSize: 30
                font.bold: true
            }

            Text {
                text: "Collect comments from faculty, reviewers, and classmates after the demo."
                color: theme.textSecondary
                font.pixelSize: 15
                wrapMode: Text.WordWrap
                width: parent.width
            }

            StarRating {
                id: starRating
                anchors.horizontalCenter: parent.horizontalCenter
            }

            TextArea {
                id: commentBox
                width: parent.width
                height: 180
                color: theme.textPrimary
                placeholderText: "Write your feedback here..."
                placeholderTextColor: theme.textSecondary
                wrapMode: TextEdit.Wrap
                font.pixelSize: 15
                leftPadding: 16
                rightPadding: 16
                topPadding: 14
                bottomPadding: 14

                background: Rectangle {
                    radius: 18
                    color: "#223047"
                    border.width: 1
                    border.color: "#5F7FA0"
                }
            }

            RowLayout {
                width: parent.width
                spacing: 12

                PrimaryButton {
                    Layout.fillWidth: true
                    text: "Submit"
                    onClicked: backend.submitFeedback(starRating.rating, commentBox.text)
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
                id: feedbackStatus
                width: parent.width
                color: theme.textSecondary
                wrapMode: Text.WordWrap
            }
        }
    }

    Connections {
        target: backend

        function onFeedbackResult(ok, message) {
            feedbackStatus.text = message
            feedbackStatus.color = ok ? theme.success : theme.danger

            if (ok)
                commentBox.text = ""
        }
    }
}
