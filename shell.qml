
import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Qt.labs.settings

FloatingWindow {
    id: root

    title: "ASUS Aura Control"
    width: 460
    height: 790
    minimumSize: Qt.size(460, 790)
    color: "#0b1020"

    property real hue: 0.60
    property real saturation: 0.85
    property color selectedColor: Qt.hsva(hue, saturation, 1, 1)

    property string hexInput: "000000"
    property string brightness: "high"
    property string effectSpeed: "med"
    property string waveDirection: "right"
    property string currentEffect: "Static"
    property string message: "Ready"

    property var favoriteList: saved.favoriteColors.split(",")

    function hexValue(c) {
        function part(v) {
            return Math.round(v * 255).toString(16).padStart(2, "0")
        }
        return (part(c.r) + part(c.g) + part(c.b)).toUpperCase()
    }

    function loadColor(hex) {
        let r = parseInt(hex.substring(0, 2), 16) / 255
        let g = parseInt(hex.substring(2, 4), 16) / 255
        let b = parseInt(hex.substring(4, 6), 16) / 255

        let max = Math.max(r, g, b)
        let min = Math.min(r, g, b)
        let delta = max - min

        let h = 0
        let s = max === 0 ? 0 : delta / max

        if (delta !== 0) {
            if (max === r)
                h = ((g - b) / delta) % 6
            else if (max === g)
                h = (b - r) / delta + 2
            else
                h = (r - g) / delta + 4

            h /= 6
            if (h < 0)
                h += 1
        }

        hue = h
        saturation = s
        colorCanvas.requestPaint()
    }

    function applyHexInput() {
        let hex = hexInput.replace("#", "").trim()

        if (/^[0-9A-Fa-f]{6}$/.test(hex)) {
            hex = hex.toUpperCase()
            hexInput = hex
            loadColor(hex)
            message = "HEX colour loaded"
            return true
        }

        message = "Invalid HEX colour"
        return false
    }

    function updateColor(x, y) {
        let cx = wheel.width / 2
        let cy = wheel.height / 2
        let dx = x - cx
        let dy = y - cy
        let radius = Math.min(cx, cy) - 7
        let distance = Math.sqrt(dx * dx + dy * dy)

        if (distance > radius)
            return

        hue = (Math.atan2(dy, dx) * 180 / Math.PI + 360) % 360 / 360
        saturation = Math.min(distance / radius, 1)
        colorCanvas.requestPaint()
    }

    function runCommand(args, description) {
        runner.exec(args)
        message = description
    }

    function applyEffect() {
        if (hexField.activeFocus && !applyHexInput())
            return

        let color = hexValue(selectedColor)
        hexInput = hexValue(selectedColor)

        if (currentEffect === "Static") {
            runCommand([
                "asusctl", "aura", "effect", "static",
                "-c", color
            ], "Static colour applied")
        } else if (currentEffect === "Breathe") {
            runCommand([
                "asusctl", "aura", "effect", "breathe",
                "--colour", color,
                "--colour2", "000000",
                "--speed", effectSpeed
            ], "Breathe effect applied")
        } else if (currentEffect === "Rainbow Cycle") {
            runCommand([
                "asusctl", "aura", "effect", "rainbow-cycle",
                "--speed", effectSpeed
            ], "Rainbow Cycle applied")
        } else if (currentEffect === "Rainbow Wave") {
            runCommand([
                "asusctl", "aura", "effect", "rainbow-wave",
                "--direction", waveDirection,
                "--speed", effectSpeed
            ], "Rainbow Wave applied")
        } else if (currentEffect === "Pulse") {
            runCommand([
                "asusctl", "aura", "effect", "pulse",
                "-c", color
            ], "Pulse effect applied")
        }
    }

    function setBrightness(value) {
        brightness = value
        runCommand(
            ["asusctl", "leds", "set", value],
            "Brightness: " + value
        )
    }

    function saveFavorite(index) {
        let list = saved.favoriteColors.split(",")
        list[index] = hexValue(selectedColor)
        saved.favoriteColors = list.join(",")
        favoriteList = list
        message = "Favourite " + (index + 1) + " saved"
    }

    function applyFavorite(hex) {
        loadColor(hex)
        hexInput = hex.toUpperCase()
        currentEffect = "Static"

        runCommand([
            "asusctl", "aura", "effect", "static",
            "-c", hex.toUpperCase()
        ], "Favourite colour applied")
    }

    onSelectedColorChanged: {
        if (typeof hexField !== "undefined" && !hexField.activeFocus)
            hexInput = hexValue(selectedColor)
    }

    Component.onCompleted: {
        hexInput = hexValue(selectedColor)
    }

    Settings {
        id: saved
        category: "asus-rgb"
        property string favoriteColors:
            "001F3F,0066FF,00FFFF,8B00FF,FF0080,FFFFFF"
    }

    Process {
        id: runner
    }

    component SectionLabel: Label {
        color: "#91a4c4"
        font.pixelSize: 10
        font.bold: true
    }

    Flickable {
        id: flick
        anchors.fill: parent
        clip: true
        contentWidth: width
        contentHeight: content.implicitHeight + 36
        boundsBehavior: Flickable.StopAtBounds

        ScrollBar.vertical: ScrollBar {
            policy: ScrollBar.AsNeeded
        }

        ColumnLayout {
            id: content
            x: 18
            y: 18
            width: flick.width - 36
            spacing: 9.3

            RowLayout {
                Layout.fillWidth: true

                ColumnLayout {
                    spacing: 2

                    Label {
                        text: "ASUS AURA SYNC"
                        color: "#f0f4ff"
                        font.pixelSize: 22
                        font.bold: true
                    }

                    Label {
                        text: "Keyboard RGB Controller"
                        color: "#7185a8"
                        font.pixelSize: 9
                    }
                }

                Item {
                    Layout.fillWidth: true
                }

                Rectangle {
                    radius: 8
                    color: "#172b4b"
                    border.color: "#284a78"
                    implicitWidth: 49
                    implicitHeight: 27

                    Label {
                        anchors.centerIn: parent
                        text: "RGB"
                        color: "#79b5ff"
                        font.pixelSize: 11
                        font.bold: true
                    }
                }
            }

            Rectangle {
                Layout.fillWidth: true
                height: 1
                color: "#202d46"
            }

            SectionLabel {
                text: "COLOUR PICKER"
            }

            Item {
                id: wheel
                Layout.alignment: Qt.AlignHCenter
                width: 218
                height: 218

                Canvas {
                    id: colorCanvas
                    anchors.fill: parent

                    onPaint: {
                        let ctx = getContext("2d")
                        let cx = width / 2
                        let cy = height / 2
                        let radius = Math.min(cx, cy) - 7

                        ctx.clearRect(0, 0, width, height)

                        for (let i = 0; i < 360; i++) {
                            let a1 = i * Math.PI / 180
                            let a2 = (i + 1.5) * Math.PI / 180

                            ctx.beginPath()
                            ctx.moveTo(cx, cy)
                            ctx.arc(cx, cy, radius, a1, a2)
                            ctx.closePath()
                            ctx.fillStyle = Qt.hsva(i / 360, 1, 1, 1)
                            ctx.fill()
                        }

                        let gradient = ctx.createRadialGradient(
                            cx, cy, 0, cx, cy, radius
                        )
                        gradient.addColorStop(0, "rgba(255,255,255,1)")
                        gradient.addColorStop(1, "rgba(255,255,255,0)")

                        ctx.beginPath()
                        ctx.arc(cx, cy, radius, 0, Math.PI * 2)
                        ctx.fillStyle = gradient
                        ctx.fill()

                        let sx = cx + Math.cos(root.hue * Math.PI * 2) *
                                 root.saturation * radius
                        let sy = cy + Math.sin(root.hue * Math.PI * 2) *
                                 root.saturation * radius

                        ctx.beginPath()
                        ctx.arc(sx, sy, 9, 0, Math.PI * 2)
                        ctx.fillStyle = "#ffffff"
                        ctx.fill()

                        ctx.beginPath()
                        ctx.arc(sx, sy, 6, 0, Math.PI * 2)
                        ctx.fillStyle = root.selectedColor
                        ctx.fill()

                        ctx.beginPath()
                        ctx.arc(sx, sy, 9, 0, Math.PI * 2)
                        ctx.lineWidth = 1.5
                        ctx.strokeStyle = "#ffffff"
                        ctx.stroke()
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    onPressed: root.updateColor(mouseX, mouseY)

                    onPositionChanged: {
                        if (pressed)
                            root.updateColor(mouseX, mouseY)
                    }
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 9

                Rectangle {
                    width: 43
                    height: 43
                    radius: 12
                    color: root.selectedColor
                    border.width: 2
                    border.color: "#ffffff"
                }

                ColumnLayout {
                    spacing: 3

                    Label {
                        text: "HEX COLOUR"
                        color: "#7185a8"
                        font.pixelSize: 9
                    }

                    TextField {
                        id: hexField
                        Layout.preferredWidth: 125
                        Layout.preferredHeight: 34

                        text: root.hexInput
                        placeholderText: "RRGGBB"
                        color: "#f0f4ff"
                        font.pixelSize: 15
                        font.bold: true
                        selectByMouse: true
                        maximumLength: 7
                        validator: RegularExpressionValidator {
                            regularExpression: /^#?[0-9A-Fa-f]{0,6}$/
                        }

                        onTextEdited: root.hexInput = text

                        onAccepted: {
                            root.applyHexInput()
                            focus = false
                        }

                        onEditingFinished: {
                            if (text.replace("#", "").length === 6)
                                root.applyHexInput()
                        }

                        background: Rectangle {
                            radius: 7
                            color: "#121e34"
                            border.width: 1
                            border.color: hexField.activeFocus
                                           ? "#4c91ed" : "#263650"
                        }
                    }
                }

                Item {
                    Layout.fillWidth: true
                }

                Button {
                    text: "APPLY"
                    implicitWidth: 82
                    implicitHeight: 38
                    onClicked: root.applyEffect()

                    background: Rectangle {
                        radius: 9
                        color: parent.down ? "#1b4f99" : "#2868cf"
                    }

                    contentItem: Label {
                        text: parent.text
                        color: "white"
                        font.pixelSize: 11
                        font.bold: true
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                }
            }

            Rectangle {
                Layout.fillWidth: true
                height: 1
                color: "#202d46"
            }

            RowLayout {
                Layout.fillWidth: true

                SectionLabel {
                    text: "FAVOURITE COLOURS"
                }

                Item {
                    Layout.fillWidth: true
                }

                Label {
                    text: "TAP TO APPLY  ·  SAVE TO UPDATE"
                    color: "#607391"
                    font.pixelSize: 8
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 7

                Repeater {
                    model: 6

                    delegate: ColumnLayout {
                        required property int index
                        Layout.fillWidth: true
                        spacing: 4

                        Button {
                            Layout.fillWidth: true
                            implicitHeight: 34

                            background: Rectangle {
                                radius: 9
                                color: "#" + root.favoriteList[index]
                                border.width: 2
                                border.color: "#7185a8"
                            }

                            onClicked: root.applyFavorite(
                                root.favoriteList[index]
                            )
                        }

                        Button {
                            Layout.fillWidth: true
                            implicitHeight: 21
                            text: "SAVE"

                            onClicked: root.saveFavorite(index)

                            background: Rectangle {
                                radius: 5
                                color: "#17243e"
                            }

                            contentItem: Label {
                                text: parent.text
                                color: "#9bbfff"
                                font.pixelSize: 8
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                        }
                    }
                }
            }

            Rectangle {
                Layout.fillWidth: true
                height: 1
                color: "#202d46"
            }

            SectionLabel {
                text: "LIGHTING EFFECTS"
            }

            GridLayout {
                Layout.fillWidth: true
                columns: 5
                rowSpacing: 7
                columnSpacing: 7

                Repeater {
                    model: [
                        {name: "Static", icon: "◉"},
                        {name: "Breathe", icon: "≋"},
                        {name: "Rainbow Cycle", icon: "⟳"},
                        {name: "Rainbow Wave", icon: "〰"},
                        {name: "Pulse", icon: "✳"}
                    ]

                    delegate: Button {
                        required property var modelData

                        Layout.fillWidth: true
                        Layout.minimumWidth: 0
                        Layout.preferredWidth: 1
                        Layout.maximumWidth: 10000
                        implicitHeight: 62
                        padding: 3

                        onClicked: root.currentEffect = modelData.name

                        background: Rectangle {
                            radius: 9
                            color: root.currentEffect === modelData.name
                                   ? "#1d3e69" : "#131f35"
                            border.width: 1
                            border.color: root.currentEffect === modelData.name
                                          ? "#4c91ed" : "#263650"
                        }

                        contentItem: Column {
                            spacing: 4

                            Label {
                                anchors.horizontalCenter: parent.horizontalCenter
                                text: modelData.icon
                                color: root.currentEffect === modelData.name
                                       ? "#8ec2ff" : "#9aabc5"
                                font.pixelSize: 19
                            }

                            Label {
                                anchors.horizontalCenter: parent.horizontalCenter
                                text: modelData.name
                                color: root.currentEffect === modelData.name
                                       ? "#ffffff" : "#a4b3cb"
                                font.pixelSize: 8
                                font.bold: root.currentEffect === modelData.name
                            }
                        }
                    }
                }
            }

            RowLayout {
                Layout.fillWidth: true
                visible: root.currentEffect !== "Static" &&
                         root.currentEffect !== "Pulse"

                Label {
                    text: "Speed"
                    color: "#91a4c4"
                    font.pixelSize: 10
                }

                Item {
                    Layout.fillWidth: true
                }

                Repeater {
                    model: ["low", "med", "high"]

                    delegate: Button {
                        required property string modelData
                        implicitWidth: 52
                        implicitHeight: 27
                        text: modelData.toUpperCase()

                        onClicked: root.effectSpeed = modelData

                        background: Rectangle {
                            radius: 6
                            color: root.effectSpeed === modelData
                                   ? "#2868cf" : "#17243e"
                        }

                        contentItem: Label {
                            text: parent.text
                            color: "white"
                            font.pixelSize: 9
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                        }
                    }
                }
            }

            RowLayout {
                Layout.fillWidth: true
                visible: root.currentEffect === "Rainbow Wave"

                Label {
                    text: "Direction"
                    color: "#91a4c4"
                    font.pixelSize: 10
                }

                Item {
                    Layout.fillWidth: true
                }

                ComboBox {
                    Layout.preferredWidth: 125
                    Layout.preferredHeight: 30
                    model: ["left", "right", "up", "down"]
                    currentIndex: 1
                    onActivated: root.waveDirection = currentText
                }
            }

            Button {
                Layout.fillWidth: true
                implicitHeight: 35
                text: "APPLY LIGHTING EFFECT"
                onClicked: root.applyEffect()

                background: Rectangle {
                    radius: 9
                    color: parent.down ? "#1b4f99" : "#172b49"
                    border.color: "#315783"
                }

                contentItem: Label {
                    text: parent.text
                    color: "#a8ceff"
                    font.pixelSize: 10
                    font.bold: true
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }
            }

            Rectangle {
                Layout.fillWidth: true
                height: 1
                color: "#202d46"
            }

            RowLayout {
                Layout.fillWidth: true

                SectionLabel {
                    text: "KEYBOARD BRIGHTNESS"
                }

                Item {
                    Layout.fillWidth: true
                }

                Label {
                    text: "LED LEVEL"
                    color: "#607391"
                    font.pixelSize: 8
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 7

                Repeater {
                    model: [
                        {label: "0%", value: "off"},
                        {label: "25%", value: "low"},
                        {label: "50%", value: "med"},
                        {label: "100%", value: "high"}
                    ]

                    delegate: Button {
                        required property var modelData
                        Layout.fillWidth: true
                        implicitHeight: 37
                        text: modelData.label

                        onClicked: root.setBrightness(modelData.value)

                        background: Rectangle {
                            radius: 8
                            color: root.brightness === modelData.value
                                   ? "#2868cf" : "#17243e"
                            border.width: 1
                            border.color: root.brightness === modelData.value
                                          ? "#5a9df5" : "#263650"
                        }

                        contentItem: Label {
                            text: parent.text
                            color: "white"
                            font.pixelSize: 10
                            font.bold: true
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                        }
                    }
                }
            }

            Rectangle {
                Layout.fillWidth: true
                height: 32
                radius: 8
                color: "#121e34"
                border.color: "#202d46"

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 11
                    anchors.rightMargin: 11

                    Rectangle {
                        width: 6
                        height: 6
                        radius: 3
                        color: "#65a5ff"
                    }

                    Label {
                        Layout.fillWidth: true
                        text: root.message
                        color: "#91baff"
                        font.pixelSize: 9
                    }

                    Label {
                        text: "ASUS AURA"
                        color: "#536783"
                        font.pixelSize: 8
                    }
                }
            }

            Label {
                Layout.fillWidth: true
                text: "Made With ❤️ By Pasindu Samarasingha"
                color: "#7185a8"
                font.pixelSize: 12
                horizontalAlignment: Text.AlignHCenter
            }
        }
    }
}
