/* SPDX-FileCopyrightText: 2020 Adriaan de Groot <groot@kde.org>
   SPDX-FileCopyrightText: 2021 Anke Boersma <demm@kaosx.us>
   SPDX-License-Identifier: GPL-3.0-or-later

   The steps as a row of pills, in the colours of the desktop's theme.
*/

import io.calamares.ui 1.0
import io.calamares.core 1.0

import QtQuick
import QtQuick.Layouts

Item {
    id: sideBar
    height: 52

    SystemPalette { id: colors }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 12
        anchors.rightMargin: 12
        spacing: 4

        Image {
            Layout.rightMargin: 8
            Layout.preferredWidth: 28
            Layout.preferredHeight: 28
            source: "file:/" + Branding.imagePath(Branding.ProductLogo)
            sourceSize: Qt.size(56, 56)
        }

        Repeater {
            model: ViewManager

            Rectangle {
                readonly property bool current: index === ViewManager.currentStepIndex

                Layout.fillWidth: true
                Layout.preferredWidth: 1
                Layout.preferredHeight: 32
                radius: height / 2
                color: current ? colors.highlight : "transparent"
                Behavior on color { ColorAnimation { duration: 150 } }

                Text {
                    anchors.fill: parent
                    anchors.leftMargin: 8
                    anchors.rightMargin: 8
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    elide: Text.ElideRight
                    text: display
                    color: parent.current ? colors.highlightedText : colors.windowText
                    opacity: parent.current || index < ViewManager.currentStepIndex ? 1 : 0.65
                    font.weight: parent.current ? Font.DemiBold : Font.Normal
                }
            }
        }
    }
}
