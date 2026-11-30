; Generated Code Do Not Modify
; package org.allbinary.logic.math

class Orientation extends JObject {
    f_yaw := JNull
    f_pitch := JNull
    f_roll := JNull
    static f_NONE := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "Orientation")
            return
        Orientation.f_NONE := Orientation().jinit_Orientation_3(0, 0, 0)
        Orientation.f_SINGLETON := Orientation().jinit_Orientation_3(0, 0, 0)
    }

    initFields_Orientation() {
        this.f_yaw := BasicDecimal().jinit_BasicDecimal_1(0)
        this.f_pitch := BasicDecimal().jinit_BasicDecimal_1(0)
        this.f_roll := BasicDecimal().jinit_BasicDecimal_1(0)
    }
    static getInstance_3(l_yaw, l_pitch, l_roll) {
        Orientation.f_SINGLETON.f_yaw.setint_1(l_yaw)
        Orientation.f_SINGLETON.f_pitch.setint_1(l_pitch)
        Orientation.f_SINGLETON.f_roll.setint_1(l_roll)
        return Orientation.f_SINGLETON
    }
    jinit_Orientation_3(l_yaw, l_pitch, l_roll) {
        this.jinit_JObject_0()
        this.initFields_Orientation()
        this.f_yaw.setint_1(l_yaw)
        this.f_pitch.setint_1(l_pitch)
        this.f_roll.setint_1(l_roll)
        return this
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("Y: ")
        l_stringBuffer.append_1(this.f_yaw.toString_0())
        l_stringBuffer.append_1(" P: ")
        l_stringBuffer.append_1(this.f_pitch.toString_0())
        l_stringBuffer.append_1(" R: ")
        l_stringBuffer.append_1(this.f_roll.toString_0())
        return l_stringBuffer.toString_0()
    }
}


