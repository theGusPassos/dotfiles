import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.components as PC3
import org.kde.kirigami as Kirigami
import org.kde.taskmanager as TaskManager

PlasmoidItem {
    id: root

    preferredRepresentation: fullRepresentation

    TaskManager.VirtualDesktopInfo { id: vdi }

    function activate(offset) {
        const ids = vdi.desktopIds;
        const i = ids.indexOf(vdi.currentDesktop) + offset;
        if (i >= 0 && i < ids.length) vdi.requestActivate(ids[i]);
    }

    fullRepresentation: RowLayout {
        spacing: Kirigami.Units.smallSpacing
        Layout.minimumWidth: implicitWidth

        Repeater {
            model: vdi.desktopIds

            Rectangle {
                readonly property bool active: modelData === vdi.currentDesktop

                Layout.preferredWidth: Kirigami.Units.gridUnit * 1.5
                Layout.preferredHeight: Math.round(root.height * 0.88)
                radius: height / 2
                color: active ? Kirigami.Theme.highlightColor
                     : hover.hovered ? Qt.alpha(Kirigami.Theme.textColor, 0.1)
                     : "transparent"

                PC3.Label {
                    anchors.centerIn: parent
                    text: index + 1
                    color: active ? Kirigami.Theme.highlightedTextColor : Kirigami.Theme.textColor
                    opacity: active ? 1 : 0.6
                    font.bold: active
                }

                HoverHandler { id: hover }
                TapHandler { onTapped: vdi.requestActivate(modelData) }
            }
        }

        WheelHandler {
            acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
            onWheel: event => root.activate(event.angleDelta.y > 0 ? -1 : 1)
        }
    }
}
