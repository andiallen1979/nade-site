import QtQuick
import QtQuick.Controls
import SddmComponents 2.0

Rectangle {
    id: root
    width: 1280
    height: 800
    color: "#0e0b10"

    property int selectedSessionIndex: findDefaultSession()

    function findDefaultSession() {
        var target = config.defaultSession || "gamescope-session.desktop"
        for (var i = 0; i < sessionModel.rowCount(); i++) {
            var idx = sessionModel.index(i, 0)
            var file = String(sessionModel.data(idx, Qt.UserRole + 2) || "")
            var name = String(sessionModel.data(idx, Qt.UserRole + 4) || "")
            if (file.indexOf(target) !== -1 || name.toLowerCase().indexOf("gamescope") !== -1) {
                return i
            }
        }
        return sessionModel.lastIndex >= 0 ? sessionModel.lastIndex : 0
    }

    function currentSessionName() {
        if (sessionModel.rowCount() === 0) return "Default"
        var idx = sessionModel.index(root.selectedSessionIndex, 0)
        return String(sessionModel.data(idx, Qt.UserRole + 4) || "Default")
    }

    Image {
        anchors.fill: parent
        source: config.background || ""
        fillMode: Image.PreserveAspectCrop
    }

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop { position: 0.0; color: "#cc0d0a0f" }
            GradientStop { position: 0.55; color: "#770d0a0f" }
            GradientStop { position: 1.0; color: "#220d0a0f" }
        }
    }

    Column {
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: parent.left
        anchors.leftMargin: 90
        spacing: 28
        width: Math.min(parent.width * 0.52, 620)

        Text {
            text: "Select Player"
            color: "#f4eae4"
            font.pixelSize: 34
            font.bold: true
            style: Text.Outline
            styleColor: "#99000000"
        }
        ListView {
            id: userList
            width: parent.width
            height: 224
            orientation: ListView.Horizontal
            spacing: 22
            model: userModel
            focus: true
            clip: true

            Keys.onReturnPressed: { if (currentItem) currentItem.triggerLogin() }
            Keys.onEnterPressed: { if (currentItem) currentItem.triggerLogin() }

            delegate: Rectangle {
                id: card
                width: 184
                height: 214
                radius: 14
                property bool active: ListView.isCurrentItem || mouseArea.containsMouse

                color: active ? "#d95a1d2c" : "#bf17121a"
                border.color: active ? "#d98245" : "#664a3842"
                border.width: active ? 2 : 1

                function triggerLogin() {
                    sddm.login(model.name, "", root.selectedSessionIndex)
                }

                Column {
                    anchors.centerIn: parent
                    spacing: 14

                    Rectangle {
                        width: 112
                        height: 112
                        radius: 56
                        anchors.horizontalCenter: parent.horizontalCenter
                        color: "#241b24"
                        border.color: card.active ? "#e39c5d" : "#4d3c47"
                        border.width: 2
                        clip: true

                        Image {
                            anchors.fill: parent
                            anchors.margins: 2
                            source: model.icon || ""
                            fillMode: Image.PreserveAspectCrop
                        }
                    }

                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: model.realName !== "" ? model.realName : model.name
                        color: "#f7efe9"
                        font.pixelSize: 20
                        font.bold: true
                        elide: Text.ElideRight
                        width: 160
                        horizontalAlignment: Text.AlignHCenter
                    }
                }

                MouseArea {
                    id: mouseArea
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: {
                        userList.currentIndex = index
                        card.triggerLogin()
                    }
                }
            }
        }

        Row {
            spacing: 12

            Repeater {
                model: [
                    { label: "Session: " + root.currentSessionName(), action: "session" },
                    { label: "Reboot", action: "reboot" },
                    { label: "Power Off", action: "poweroff" }
                ]

                delegate: Rectangle {
                    id: btn
                    height: 38
                    width: btnText.implicitWidth + 28
                    radius: 8
                    color: btnMouse.containsMouse ? "#dd6b2334" : "#cc18121b"
                    border.color: btnMouse.containsMouse ? "#d98245" : "#66523d46"
                    border.width: 1

                    Text {
                        id: btnText
                        anchors.centerIn: parent
                        text: modelData.label
                        color: "#f4eae4"
                        font.pixelSize: 14
                        font.bold: true
                    }

                    MouseArea {
                        id: btnMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: {
                            if (modelData.action === "session") {
                                root.selectedSessionIndex = (root.selectedSessionIndex + 1) % sessionModel.rowCount()
                            } else if (modelData.action === "reboot") {
                                sddm.reboot()
                            } else if (modelData.action === "poweroff") {
                                sddm.powerOff()
                            }
                        }
                    }
                }
            }
        }
    }
}
