import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import AppPreview 1.0

Item {
    property var stackView
    property string currentUser: backend.getCurrentUser()
    property string selectedImagePath: ""

    AppTheme { id: theme }

    function showPreview(path) {
        previewItem.loadFromPath(path)
    }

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

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 18

        GlassPanel {
            Layout.fillWidth: true
            Layout.preferredHeight: 110

            Column {
                anchors.fill: parent
                anchors.margins: 26
                spacing: 8

                Text {
                    text: "Image Detection"
                    color: theme.textPrimary
                    font.pixelSize: 30
                    font.bold: true
                }

                Text {
                    text: "Choose a face image, run detection, and present the annotated result directly from your desktop app."
                    color: theme.textSecondary
                    font.pixelSize: 15
                    wrapMode: Text.WordWrap
                    width: parent.width
                }
            }
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 18

            GlassPanel {
                Layout.fillWidth: true
                Layout.fillHeight: true

                Column {
                    anchors.fill: parent
                    anchors.margins: 24
                    spacing: 16

                    Text {
                        text: "Selected or processed image"
                        color: theme.textPrimary
                        font.pixelSize: 20
                        font.bold: true
                    }

                    Rectangle {
                        width: parent.width
                        height: parent.height - 120
                        radius: 22
                        color: "#182132"
                        border.width: 1
                        border.color: theme.lineSoft

                        PreviewItem {
                            id: previewItem
                            anchors.fill: parent
                            anchors.margins: 14
                        }

                        Text {
                            anchors.centerIn: parent
                            text: "No image selected yet"
                            color: theme.textSecondary
                            font.pixelSize: 18
                            visible: selectedImagePath.length === 0
                        }
                    }
                }
            }

            GlassPanel {
                Layout.preferredWidth: 360
                Layout.fillHeight: true

                Column {
                    anchors.fill: parent
                    anchors.margins: 24
                    spacing: 16

                    Text {
                        text: "Analysis Panel"
                        color: theme.textPrimary
                        font.pixelSize: 22
                        font.bold: true
                    }

                    Text {
                        text: selectedImagePath.length > 0 ? selectedImagePath : "Choose a local file to start."
                        color: theme.textSecondary
                        font.pixelSize: 14
                        wrapMode: Text.WrapAnywhere
                        width: parent.width
                    }

                    PrimaryButton {
                        width: parent.width
                        text: "Choose Image"
                        onClicked: backend.chooseImage()
                    }

                    PrimaryButton {
                        width: parent.width
                        text: "Run Detection"
                        baseColor: "#2C7BE5"
                        onClicked: backend.detectSelectedImage()
                    }

                    Rectangle {
                        width: parent.width
                        height: 1
                        color: theme.lineSoft
                        opacity: 0.4
                    }

                    Text {
                        id: resultLabel
                        text: "Result: waiting for analysis"
                        color: theme.textPrimary
                        font.pixelSize: 18
                        font.bold: true
                        wrapMode: Text.WordWrap
                        width: parent.width
                    }

                    Text {
                        id: reasonLabel
                        text: "Reason: choose an image and click Run Detection."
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
                }
            }
        }
    }

    Connections {
        target: backend

        function onSelectedImageChanged(path, previewUrl) {
            selectedImagePath = path
            showPreview(path)
            resultLabel.text = "Result: ready to analyze"
            resultLabel.color = theme.textPrimary
            reasonLabel.text = "Reason: uploaded image preview loaded successfully."
            reasonLabel.color = theme.textSecondary
        }

        function onDetectResult(result, reason, outputPath) {
            resultLabel.text = "Result: " + result
            resultLabel.color = result === "REAL FACE" ? theme.success : (result === "FAKE FACE" ? theme.danger : theme.textPrimary)
            reasonLabel.text = "Reason: " + reason
            reasonLabel.color = theme.textSecondary

            if (outputPath.length > 0)
                showPreview(outputPath)
        }
    }
}
