import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Item {
    property var stackView

    AppTheme { id: theme }

    function openPage(pageFile, props) {
        stackView.push(Qt.resolvedUrl(pageFile), props)
    }

    Rectangle {
        anchors.fill: parent
        color: "transparent"

        RowLayout {
            anchors.fill: parent
            anchors.margins: 24
            spacing: 28

            GlassPanel {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: 1.08

                Column {
                    anchors.fill: parent
                    anchors.margins: 34
                    spacing: 18

                    Text {
                        text: "FAKE FACE DETECTION"
                        color: theme.textPrimary
                        font.pixelSize: 34
                        font.bold: true
                    }

                    Text {
                        text: "Detect suspicious face content with a presentation-ready desktop interface for image review, webcam testing, and result tracking."
                        color: theme.textSecondary
                        font.pixelSize: 17
                        wrapMode: Text.WordWrap
                        width: parent.width * 0.92
                    }

                    Rectangle {
                        width: parent.width
                        height: 1
                        color: theme.lineSoft
                        opacity: 0.45
                    }

                    Rectangle {
                        width: parent.width
                        height: 430
                        radius: 28
                        color: "#112033"
                        border.width: 1
                        border.color: "#4C6A8B"
                        clip: true

                        Image {
                            anchors.fill: parent
                            source: "../asserts/login-hero.jpeg"
                            fillMode: Image.PreserveAspectCrop
                            smooth: true
                        }

                        Rectangle {
                            anchors.fill: parent
                            gradient: Gradient {
                                GradientStop { position: 0.0; color: "#22102235" }
                                GradientStop { position: 1.0; color: "#AA08101E" }
                            }
                        }

                        Column {
                            anchors.left: parent.left
                            anchors.right: parent.right
                            anchors.bottom: parent.bottom
                            anchors.margins: 24
                            spacing: 8

                            Text {
                                text: "Presentation View"
                                color: "#F7FBFF"
                                font.pixelSize: 28
                                font.bold: true
                            }

                            Text {
                                text: "A focused visual identity for your final-year project with strong first impression and cleaner alignment."
                                color: "#D9E7FF"
                                font.pixelSize: 15
                                wrapMode: Text.WordWrap
                                width: parent.width
                            }
                        }
                    }
                }
            }

            GlassPanel {
                Layout.preferredWidth: 430
                Layout.fillHeight: true

                Column {
                    anchors.centerIn: parent
                    width: parent.width - 72
                    spacing: 15

                    Text {
                        text: "Sign In"
                        color: theme.textPrimary
                        font.pixelSize: 32
                        font.bold: true
                        anchors.horizontalCenter: parent.horizontalCenter
                    }

                    Text {
                        text: "Welcome back. Log in to continue your analysis workflow."
                        color: theme.textSecondary
                        font.pixelSize: 15
                        wrapMode: Text.WordWrap
                        horizontalAlignment: Text.AlignHCenter
                        width: parent.width
                    }

                    AppTextField {
                        id: usernameField
                        width: parent.width
                        placeholderText: "Username"
                    }

                    AppTextField {
                        id: passwordField
                        width: parent.width
                        placeholderText: "Password"
                        echoMode: TextInput.Password
                    }

                    PrimaryButton {
                        width: parent.width
                        text: "Login"
                        onClicked: backend.login(usernameField.text, passwordField.text)
                    }

                    PrimaryButton {
                        width: parent.width
                        text: "Create Account"
                        baseColor: "#2C4C7C"
                        onClicked: openPage("RegisterPage.qml", { stackView: stackView })
                    }

                    PrimaryButton {
                        width: parent.width
                        text: "Forgot Password"
                        baseColor: "#31425D"
                        onClicked: openPage("ForgotPage.qml", { stackView: stackView })
                    }

                    Row {
                        width: parent.width
                        spacing: 10

                        Rectangle {
                            width: (parent.width - 10) / 2
                            height: 1
                            color: theme.lineSoft
                            anchors.verticalCenter: dividerText.verticalCenter
                            opacity: 0.45
                        }

                        Text {
                            id: dividerText
                            text: "or"
                            color: theme.textSecondary
                            font.pixelSize: 14
                        }

                        Rectangle {
                            width: (parent.width - 10) / 2
                            height: 1
                            color: theme.lineSoft
                            anchors.verticalCenter: dividerText.verticalCenter
                            opacity: 0.45
                        }
                    }

                    RowLayout {
                        width: parent.width
                        spacing: 12

                        Button {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 50
                            onClicked: Qt.openUrlExternally("https://accounts.google.com/signin")

                            background: Rectangle {
                                radius: 16
                                color: "#F3F7FF"
                                border.width: 1
                                border.color: "#C8D8F4"
                            }

                            contentItem: Row {
                                spacing: 10
                                anchors.centerIn: parent

                                Image {
                                    width: 20
                                    height: 20
                                    source: "../google.png"
                                    fillMode: Image.PreserveAspectFit
                                }

                                Text {
                                    text: "Google"
                                    color: "#21334C"
                                    font.pixelSize: 15
                                    font.bold: true
                                }
                            }
                        }

                        Button {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 50
                            onClicked: Qt.openUrlExternally("https://github.com/login")

                            background: Rectangle {
                                radius: 16
                                color: "#111827"
                                border.width: 1
                                border.color: "#4C6487"
                            }

                            contentItem: Row {
                                spacing: 10
                                anchors.centerIn: parent

                                Image {
                                    width: 20
                                    height: 20
                                    source: "../github.png"
                                    fillMode: Image.PreserveAspectFit
                                }

                                Text {
                                    text: "GitHub"
                                    color: "#F4F7FE"
                                    font.pixelSize: 15
                                    font.bold: true
                                }
                            }
                        }
                    }

                    RowLayout {
                        width: parent.width
                        spacing: 10

                        Repeater {
                            model: ["Secure login", "Quick analysis", "Clean history"]

                            delegate: Rectangle {
                                required property string modelData
                                Layout.fillWidth: true
                                height: 34
                                radius: 12
                                color: "#20324A"
                                border.width: 1
                                border.color: "#46627F"

                                Text {
                                    anchors.centerIn: parent
                                    text: parent.modelData
                                    color: theme.textSecondary
                                    font.pixelSize: 12
                                    font.bold: true
                                }
                            }
                        }
                    }

                    Label {
                        id: statusLabel
                        width: parent.width
                        color: theme.textSecondary
                        wrapMode: Text.WordWrap
                        horizontalAlignment: Text.AlignHCenter
                    }
                }
            }
        }
    }

    Connections {
        target: backend

        function onLoginResult(ok, message) {
            statusLabel.text = message
            statusLabel.color = ok ? theme.success : theme.danger

            if (ok) {
                stackView.replace(Qt.resolvedUrl("HomePage.qml"), {
                    stackView: stackView,
                    currentUser: usernameField.text
                })
            }
        }
    }
}
