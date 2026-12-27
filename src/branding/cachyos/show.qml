/* SPDX-FileCopyrightText: no
   SPDX-License-Identifier: GPL-3.0-or-later

   Shown while the installer works, in the colours of the desktop's theme.
*/

import io.calamares.ui 1.0

import QtQuick

Item {
    id: show

    property bool activatedInCalamares: false
    property int current: 0
    readonly property var slides: [
        {
            title: qsTr("Your system is being installed"),
            text: qsTr("Packages are downloaded as it goes, so this takes a while. You can keep using the live desktop.")
        },
        {
            title: qsTr("CachyOS underneath"),
            text: qsTr("The installed system uses the repositories, kernels and updates of CachyOS. qdrnt only sets it up for you.")
        },
        {
            title: qsTr("Colours from your wallpaper"),
            text: qsTr("On KDE Plasma, qdrnt Glass takes its colours from your wallpaper. Change the wallpaper, and windows, icons and panels follow.")
        },
        {
            title: qsTr("Snapshots around every update"),
            text: qsTr("On Btrfs, a snapshot is made before and after each update. Btrfs Assistant brings an older one back.")
        },
        {
            title: qsTr("Need help?"),
            text: qsTr("The CachyOS wiki answers most questions: wiki.cachyos.org")
        }
    ]

    SystemPalette { id: colors }

    Timer {
        interval: 20000
        running: show.activatedInCalamares
        repeat: true
        onTriggered: show.current = (show.current + 1) % show.slides.length
    }

    Repeater {
        model: show.slides

        Column {
            anchors.centerIn: parent
            width: Math.min(parent.width - 64, 640)
            spacing: 16
            opacity: index === show.current ? 1 : 0
            Behavior on opacity { NumberAnimation { duration: 400 } }

            Image {
                anchors.horizontalCenter: parent.horizontalCenter
                width: 72
                height: 72
                source: "file:/" + Branding.imagePath(Branding.ProductLogo)
                sourceSize: Qt.size(144, 144)
            }
            Text {
                width: parent.width
                horizontalAlignment: Text.AlignHCenter
                wrapMode: Text.WordWrap
                text: modelData.title
                color: colors.windowText
                font.pointSize: 22
                font.weight: Font.DemiBold
            }
            Text {
                width: parent.width
                horizontalAlignment: Text.AlignHCenter
                wrapMode: Text.WordWrap
                text: modelData.text
                color: colors.windowText
                opacity: 0.8
                font.pointSize: 12
            }
        }
    }

    Row {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 16
        spacing: 8

        Repeater {
            model: show.slides.length

            Rectangle {
                width: index === show.current ? 24 : 8
                height: 8
                radius: 4
                color: index === show.current ? colors.highlight : colors.windowText
                opacity: index === show.current ? 1 : 0.3
                Behavior on width { NumberAnimation { duration: 200 } }
            }
        }
    }
}
