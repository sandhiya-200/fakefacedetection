import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Item {
    property var stackView
    property string currentUser: backend.getCurrentUser()

    AppTheme { id: theme }

    function openPage(pageFile) {
        stackView.push(Qt.resolvedUrl(pageFile), {
            stackView: stackView,
            currentUser: currentUser
        })
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 20

        GlassPanel {
            Layout.fillWidth: true
            Layout.preferredHeight: 165

            RowLayout {
                anchors.fill: parent
                anchors.margins: 28
                spacing: 22

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 8

                    Text {
                        text: "Control Center"
                        color: theme.textPrimary
                        font.pixelSize: 30
                        font.bold: true
                    }

                    Text {
                        text: "Welcome, " + (currentUser.length > 0 ? currentUser : "Researcher") + ". Review images, test the webcam, inspect the audit trail, and present your final-year project with confidence."
                        color: theme.textSecondary
                        font.pixelSize: 16
                        wrapMode: Text.WordWrap
                        Layout.fillWidth: true
                    }

                    RowLayout {
                        spacing: 10

                        Repeater {
                            model: ["Smart Detection", "Secure Access", "Demo Ready", "Clean History"]

                            delegate: Rectangle {
                                required property string modelData
                                radius: 12
                                color: "#20324A"
                                border.width: 1
                                border.color: "#4D6A8C"
                                implicitWidth: label.implicitWidth + 28
                                implicitHeight: 34

                                Text {
                                    id: label
                                    anchors.centerIn: parent
                                    text: parent.modelData
                                    color: theme.textSecondary
                                    font.pixelSize: 13
                                    font.bold: true
                                }
                            }
                        }
                    }
                }

                Column {
                    spacing: 10

                    Repeater {
                        model: [
                            { value: "5", label: "core modules" },
                            { value: "24/7", label: "demo-ready layout" },
                            { value: "100%", label: "desktop focused" }
                        ]

                        delegate: Rectangle {
                            required property var modelData
                            width: 180
                            height: 38
                            radius: 14
                            color: "#1F2D42"
                            border.width: 1
                            border.color: "#49627F"

                            Row {
                                anchors.centerIn: parent
                                spacing: 8

                                Text {
                                    text: modelData.value
                                    color: theme.accent
                                    font.pixelSize: 18
                                    font.bold: true
                                }

                                Text {
                                    text: modelData.label
                                    color: theme.textSecondary
                                    font.pixelSize: 13
                                }
                            }
                        }
                    }
                }
            }
        }

        GridLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            columns: width > 980 ? 3 : 2
            rowSpacing: 18
            columnSpacing: 18

            Repeater {
                model: [
                    { title: "Image Detection", subtitle: "Choose a photo and run annotated screening.", page: "ImagePage.qml", color: "#4A9DFF" },
                    { title: "Webcam Detection", subtitle: "Open a live webcam session for manual review.", page: "WebcamPage.qml", color: "#3E8ED0" },
                    { title: "History", subtitle: "Display previous results stored for the active user.", page: "HistoryPage.qml", color: "#2F7DB8" },
                    { title: "About", subtitle: "Present your project idea, tools, and feature set.", page: "AboutPage.qml", color: "#5274D6" },
                    { title: "Rate Us", subtitle: "Collect demo feedback and reviewer comments.", page: "RatePage.qml", color: "#7A6BFF" }
                ]

                delegate: GlassPanel {
                    required property var modelData
                    Layout.fillWidth: true
                    Layout.preferredHeight: 220

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 24
                        spacing: 12

                        Rectangle {
                            width: 54
                            height: 54
                            radius: 18
                            color: modelData.color
                            opacity: 0.9
                        }

                        Text {
                            text: modelData.title
                            color: theme.textPrimary
                            font.pixelSize: 22
                            font.bold: true
                            Layout.fillWidth: true
                        }

                        Text {
                            text: modelData.subtitle
                            color: theme.textSecondary
                            font.pixelSize: 14
                            wrapMode: Text.WordWrap
                            Layout.fillWidth: true
                        }

                        Item {
                            Layout.fillHeight: true
                        }

                        PrimaryButton {
                            Layout.fillWidth: true
                            text: "Open"
                            baseColor: modelData.color
                            onClicked: openPage(modelData.page)
                        }
                    }
                }
            }
        }

        RowLayout {
            Layout.fillWidth: true

            Item { Layout.fillWidth: true }

            PrimaryButton {
                text: "Log Out"
                baseColor: "#34435D"
                onClicked: stackView.replace(Qt.resolvedUrl("LoginPage.qml"), { stackView: stackView })
            }
        }
    }
}
