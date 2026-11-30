; Generated Code Do Not Modify
; package org.allbinary.game.input.analog

class AnalogLocationInput extends JObject {
    f_playerId := 0
    f_customGPoint := JNull
    f_rz := 0
    f_rightTrigger := 0
    f_leftTrigger := 0
    static f_NULL_ANALOG_LOCATION_INPUT := JNull

    static __New() {
        if (this.Prototype.__Class != "AnalogLocationInput")
            return
        AnalogLocationInput.f_NULL_ANALOG_LOCATION_INPUT := AnalogLocationInput().jinit_AnalogLocationInput_1(JR.i32(-(1)))
    }

    initFields_AnalogLocationInput() {
    }
    jinit_AnalogLocationInput_1(l_playerId) {
        this.jinit_JObject_0()
        this.initFields_AnalogLocationInput()
        this.f_playerId := l_playerId
        this.f_customGPoint := CustomGPoint().jinit_CustomGPoint_3(0, 0, 0)
        return this
    }
    getPlayerId_0() {
        return this.f_playerId
    }
    getCustomGPoint_0() {
        return this.f_customGPoint
    }
    getRz_0() {
        return this.f_rz
    }
    setRz_1(l_rz) {
        this.f_rz := l_rz
    }
    getRightTrigger_0() {
        return this.f_rightTrigger
    }
    setRightTrigger_1(l_rightTrigger) {
        this.f_rightTrigger := l_rightTrigger
    }
    getLeftTrigger_0() {
        return this.f_leftTrigger
    }
    setLeftTrigger_1(l_leftTrigger) {
        this.f_leftTrigger := l_leftTrigger
    }
}


