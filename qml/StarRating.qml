import QtQuick 2.15
import QtQuick.Controls 2.15

Row {
    id: root
    property int rating: 5
    spacing: 8

    Repeater {
        model: 5

        delegate: Button {
            required property int index
            text: index < root.rating ? "\u2605" : "\u2606"
            flat: true
            font.pixelSize: 30
            onClicked: root.rating = index + 1

            background: Rectangle {
                color: "transparent"
            }

            contentItem: Text {
                text: parent.text
                color: index < root.rating ? "#FFD56B" : "#7F91AC"
                font.pixelSize: 30
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }
        }
    }
}
