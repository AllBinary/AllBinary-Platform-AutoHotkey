; Generated Code Do Not Modify
; package org.allbinary.game.input

class InputProcessor extends JObject {
    f_gameInputStrings := JNull

    initFields_InputProcessor() {
        this.f_gameInputStrings := GameInputStrings.getInstance_0()
    }

    jinit_InputProcessor_0() {
        this.jinit_JObject_0()
        this.initFields_InputProcessor()
        return this
    }
    keyPressedByDevice_2(l_keyCode, l_deviceId) {
    }
    keyReleasedByDevice_3(l_canvas, l_keyCode, l_deviceId) {
    }
}


