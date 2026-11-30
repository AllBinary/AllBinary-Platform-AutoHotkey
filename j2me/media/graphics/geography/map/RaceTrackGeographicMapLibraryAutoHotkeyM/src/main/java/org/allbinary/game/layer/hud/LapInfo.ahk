; Generated Code Do Not Modify
; package org.allbinary.game.layer.hud

class LapInfo extends JObject {
    f_numberOfLaps := 0
    f_totalLaps := 0
    static f_NULL_LAP_INFO := JNull

    static __New() {
        if (this.Prototype.__Class != "LapInfo")
            return
        LapInfo.f_NULL_LAP_INFO := LapInfo().jinit_LapInfo_1(JR.i32(-(1)))
    }

    initFields_LapInfo() {
    }
    jinit_LapInfo_1(l_totalLaps) {
        this.jinit_JObject_0()
        this.initFields_LapInfo()
        this.f_totalLaps := l_totalLaps
        this.f_numberOfLaps := 1
        return this
    }
    add_0() {
        this.f_numberOfLaps++
    }
    getCurrentLap_0() {
        return this.f_numberOfLaps
    }
    getTotalLaps_0() {
        return this.f_totalLaps
    }
    isDone_0() {
        if ((this.f_numberOfLaps >= this.f_totalLaps)) {
            return true
        }
        return false
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("isDone: ")
        l_stringBuffer.appendboolean_1(this.isDone_0())
        l_stringBuffer.append_1(" CurrentLap: ")
        l_stringBuffer.appendint_1(this.getCurrentLap_0())
        l_stringBuffer.append_1(" Total Laps: ")
        l_stringBuffer.appendint_1(this.getTotalLaps_0())
        return l_stringBuffer.toString_0()
    }
}


