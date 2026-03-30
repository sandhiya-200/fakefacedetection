import QtQuick 2.15
import QtQuick.Controls 2.15

TextField {
    id: control
    color: "#F7FBFF"
    selectedTextColor: "#09111F"
    selectionColor: "#8AD9FF"
    placeholderTextColor: "#9AAECB"
    font.pixelSize: 15
    implicitWidth: 320
    implicitHeight: 46
    leftPadding: 16
    rightPadding: 16

    background: Rectangle {
        radius: 14
        color: "#243044"
        border.width: 1
        border.color: control.activeFocus ? "#7DDDFF" : "#4C6A8B"
        opacity: 0.94
    }
}
