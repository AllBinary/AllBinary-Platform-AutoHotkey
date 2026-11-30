; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.hud.basic.time

class HudTimer extends JObject {
    f_startTime := 0
    f_hundredthTime := 0
    f_maxTime := 0
    f_modifier := 0
    f_hundrethsString := JNull
    f_totalDigits := 0
    f_primitiveLongUtil := JNull
    f_MAX := JNull
    f_gameTickTimeDelayHelper := JNull

    initFields_HudTimer() {
        this.f_startTime := JR.i32(-(1))
        this.f_hundrethsString := PrimitiveLongSingleton.getInstance_0().f_ZERO
        this.f_totalDigits := 1
        this.f_MAX := [76, 79, 76]
        this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory.getInstance_0()
    }
    jinit_HudTimer_1(l_maxTime) {
        this.jinit_JObject_0()
        this.initFields_HudTimer()
        this.f_primitiveLongUtil := PrimitiveLongUtil.createPowerOfTen_1(l_maxTime)
        this.f_maxTime := l_maxTime
        return this
    }
    start_0() {
        this.f_hundredthTime := 0
        this.f_startTime := this.f_gameTickTimeDelayHelper.f_startTime
    }
    get_0() {
        return this.f_hundredthTime
    }
    update_0() {
        l_lastLowerTime := this.f_hundredthTime
        l_currentTime := ((((this.f_modifier + this.f_gameTickTimeDelayHelper.f_startTime)) - this.f_startTime))
        if ((l_currentTime < 0)) {
            l_currentTime := 0
        }
        this.f_hundredthTime := JR.ldiv(l_currentTime, 100)
        if ((this.f_hundredthTime >= this.f_maxTime)) {
            if ((this.f_startTime > 0)) {
                this.f_hundrethsString := this.f_MAX
            }
        } else if ((l_lastLowerTime != this.f_hundredthTime)) {
            this.f_hundrethsString := this.f_primitiveLongUtil.getCharArray_1(JR.i32(this.f_hundredthTime))
            this.f_totalDigits := this.f_primitiveLongUtil.getCurrentTotalDigits_0()
        }
    }
    reduce_1(l_value) {
        this.f_modifier := (this.f_modifier - l_value)
    }
    add_1(l_value) {
        this.f_modifier := (this.f_modifier + l_value)
    }
    getTimeChars_0() {
        return this.f_hundrethsString
    }
    getCurrentTotalDigits_0() {
        return this.f_totalDigits
    }
}


