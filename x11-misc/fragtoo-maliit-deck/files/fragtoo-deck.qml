import QtQuick 2.12

// FragOS/nade handheld Maliit layout:
// Includes F1-F12, Esc, Tab, Ctrl/Alt/Shift/Super, and dock/close controls.
// Intentionally omits dedicated numpad and arrow-key clusters for handheld thumb ergonomics.
Item {
    id: fragtooDeckLayout
    objectName: "fragtoo-deck"

    property string layoutName: "fragtoo-deck"
    property bool showFunctionRow: true
    property bool showDockButton: true
    property var functionKeys: [
        "F1", "F2", "F3", "F4", "F5", "F6",
        "F7", "F8", "F9", "F10", "F11", "F12"
    ]
    property var controlKeys: ["Esc", "Tab", "Ctrl", "Alt", "Shift", "Super", "Dock", "Close"]
}
