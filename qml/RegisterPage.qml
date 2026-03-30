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
        width: Math.min(parent.width * 0.52, 520)
        height: 560

        Column {
            anchors.fill: parent
            anchors.margins: 34
            spacing: 14

            Text {
                text: "Create Account"
                color: theme.textPrimary
                font.pixelSize: 30
                font.bold: true
            }

            Text {
                text: "Register a user for your fake-face detection system."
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
                id: passwordField
                width: parent.width
                placeholderText: "Password"
                echoMode: TextInput.Password
            }

            AppTextField {
                id: confirmField
                width: parent.width
                placeholderText: "Confirm Password"
                echoMode: TextInput.Password
            }

            AppTextField {
                id: securityField
                width: parent.width
                placeholderText: "Security Answer"
            }

            Text {
                text: "Tip: use a memorable security answer so password recovery works."
                color: theme.textSecondary
                font.pixelSize: 13
                wrapMode: Text.WordWrap
                width: parent.width
            }

            RowLayout {
                width: parent.width
                spacing: 12

                PrimaryButton {
                    Layout.fillWidth: true
                    text: "Register"
                    onClicked: backend.register(
                                   userField.text,
                                   passwordField.text,
                                   confirmField.text,
                                   securityField.text
                               )
                }

                PrimaryButton {
                    Layout.fillWidth: true
                    text: "Back"
                    baseColor: "#31425D"
                    onClicked: goBack()
                }
            }

            Label {
                id: registerStatus
                width: parent.width
                color: theme.textSecondary
                wrapMode: Text.WordWrap
            }
        }
    }

    Connections {
        target: backend

        function onRegisterResult(ok, message) {
            registerStatus.text = message
            registerStatus.color = ok ? theme.success : theme.danger
        }
    }
}
