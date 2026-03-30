import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Item {
    property var stackView

    AppTheme { id: theme }

    function goBack() {
        stackView.replace(Qt.resolvedUrl("LoginPage.qml"), { stackView: stackView })
    }

    GlassPanel {
        anchors.centerIn: parent
        width: Math.min(parent.width * 0.54, 560)
        height: 560

        Column {
            anchors.fill: parent
            anchors.margins: 34
            spacing: 14

            Text {
                text: "Reset Password"
                color: theme.textPrimary
                font.pixelSize: 30
                font.bold: true
            }

            Text {
                text: "Verify the account with its security answer, then set a new password."
                color: theme.textSecondary
                font.pixelSize: 15
                wrapMode: Text.WordWrap
                width: parent.width
            }

            AppTextField {
                id: userField
                width: parent.width
                placeholderText: "Username"
            }

            AppTextField {
                id: answerField
                width: parent.width
                placeholderText: "Security Answer"
            }

            AppTextField {
                id: newPasswordField
                width: parent.width
                placeholderText: "New Password"
                echoMode: TextInput.Password
            }

            RowLayout {
                width: parent.width
                spacing: 12

                PrimaryButton {
                    Layout.fillWidth: true
                    text: "Reset"
                    onClicked: backend.reset(userField.text, answerField.text, newPasswordField.text)
                }

                PrimaryButton {
                    Layout.fillWidth: true
                    text: "Back"
                    baseColor: "#31425D"
                    onClicked: goBack()
                }
            }

            Label {
                id: resetStatus
                width: parent.width
                color: theme.textSecondary
                wrapMode: Text.WordWrap
            }
        }
    }

    Connections {
        target: backend

        function onResetResult(ok, message) {
            resetStatus.text = message
            resetStatus.color = ok ? theme.success : theme.danger
        }
    }
}
