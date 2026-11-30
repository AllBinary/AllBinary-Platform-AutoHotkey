; Generated Code Do Not Modify
; package org.allbinary.business.advertisement

class BottomLimiter extends JObject {
    f_bottom := 0
    f_deltaY := 0
    f_lower := 0
    f_higher := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BottomLimiter")
            return
        BottomLimiter.f_instance := BottomLimiter().jinit_BottomLimiter_0()
    }

    initFields_BottomLimiter() {
    }
    static getInstance_0() {
        return BottomLimiter.f_instance
    }
    jinit_BottomLimiter_0() {
        this.jinit_JObject_0()
        this.initFields_BottomLimiter()
        return this
    }
    init_2(l_lower, l_higher) {
        this.f_lower := l_lower
        this.f_higher := l_higher
    }
    update_0() {
        l_displayInfo := DisplayInfoSingleton.getInstance_0()
        l_gameAdState := GameAdStateFactory.getInstance_0().getCurrentInstance_0()
        if (l_gameAdState.isShowingAt_0()) {
            this.f_deltaY := this.f_higher
        } else {
            this.f_deltaY := this.f_lower
        }
        this.f_bottom := JR.i32(l_displayInfo.getLastHeight_0() - this.f_deltaY)
    }
    getDeltaY_0() {
        return this.f_deltaY
    }
    getBottom_0() {
        return this.f_bottom
    }
}


