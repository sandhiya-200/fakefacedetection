import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Item {
    property var stackView
    property string currentUser: backend.getCurrentUser()
    property var historyItems: []

    AppTheme { id: theme }

    Component.onCompleted: backend.loadHistory()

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

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 24
            spacing: 16

            Text {
                text: "Detection History"
                color: theme.textPrimary
                font.pixelSize: 30
                font.bold: true
            }

            Text {
                text: "Stored records for " + (currentUser.length > 0 ? currentUser : "the active user") + "."
                color: theme.textSecondary
                font.pixelSize: 15
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 44
                radius: 16
                color: "#293449"
                border.width: 1
                border.color: "#455F7D"

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 14
                    anchors.rightMargin: 14

                    Repeater {
                        model: [
                            { label: "Date", width: 110 },
                            { label: "Time", width: 90 },
                            { label: "Image", width: 160 },
                            { label: "Result", width: 120 },
                            { label: "Reason", width: 0 }
                        ]

                        delegate: Text {
                            required property var modelData
                            Layout.preferredWidth: modelData.width
                            Layout.fillWidth: modelData.width === 0
                            text: modelData.label
                            color: theme.textPrimary
                            font.pixelSize: 14
                            font.bold: true
                        }
                    }
                }
            }

            ListView {
                Layout.fillWidth: true
                Layout.fillHeight: true
                clip: true
                spacing: 8
                model: historyItems

                delegate: Rectangle {
                    required property var modelData
                    width: ListView.view.width
                    height: 68
                    radius: 18
                    color: "#1D2839"
                    border.width: 1
                    border.color: "#3C556F"

                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 14
                        spacing: 10

                        Text {
                            Layout.preferredWidth: 110
                            text: modelData.date || "-"
                            color: theme.textSecondary
                            font.pixelSize: 13
                            elide: Text.ElideRight
                        }

                        Text {
                            Layout.preferredWidth: 90
                            text: modelData.time || "-"
                            color: theme.textSecondary
                            font.pixelSize: 13
                            elide: Text.ElideRight
                        }

                        Text {
                            Layout.preferredWidth: 160
                            text: modelData.file || "-"
                            color: theme.textPrimary
                            font.pixelSize: 13
                            elide: Text.ElideRight
                        }

                        Text {
                            Layout.preferredWidth: 120
                            text: modelData.result || "-"
                            color: modelData.result === "REAL FACE" ? theme.success : (modelData.result === "FAKE FACE" ? theme.danger : theme.textPrimary)
                            font.pixelSize: 13
                            font.bold: true
                            elide: Text.ElideRight
                        }

                        Text {
                            Layout.fillWidth: true
                            text: modelData.reason || "-"
                            color: theme.textSecondary
                            font.pixelSize: 13
                            wrapMode: Text.WordWrap
                            maximumLineCount: 2
                        }
                    }
                }

                footer: historyItems.length === 0 ? emptyView : null
            }

            Component {
                id: emptyView

                Item {
                    width: ListView.view ? ListView.view.width : 0
                    height: 100

                    Text {
                        anchors.centerIn: parent
                        text: "No history yet. Run image detection or a webcam session first."
                        color: theme.textSecondary
                        font.pixelSize: 16
                    }
                }
            }

            RowLayout {
                Layout.fillWidth: true

                PrimaryButton {
                    text: "Refresh"
                    onClicked: backend.loadHistory()
                }

                Item { Layout.fillWidth: true }

                PrimaryButton {
                    text: "Back"
                    baseColor: "#31425D"
                    onClicked: goBack()
                }

                PrimaryButton {
                    text: "Log Out"
                    baseColor: "#6A3D4C"
                    onClicked: logoutToLogin()
                }
            }
        }
    }

    Connections {
        target: backend

        function onHistoryResult(data) {
            historyItems = data
        }
    }
}
