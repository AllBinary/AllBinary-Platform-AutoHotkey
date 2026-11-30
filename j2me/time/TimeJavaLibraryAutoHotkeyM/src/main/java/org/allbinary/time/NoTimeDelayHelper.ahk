; Generated Code Do Not Modify
; package org.allbinary.time

class NoTimeDelayHelper extends TimeDelayHelper {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "NoTimeDelayHelper")
            return
        NoTimeDelayHelper.f_SINGLETON := NoTimeDelayHelper().jinit_NoTimeDelayHelper_0()
    }

    initFields_NoTimeDelayHelper() {
    }
    jinit_NoTimeDelayHelper_0() {
        this.jinit_TimeDelayHelper_1(0)
        this.initFields_NoTimeDelayHelper()
        return this
    }
    isTimeTNT_0() {
        return true
    }
    isTimeSinceTNT_1(l_delay) {
        return true
    }
    isTime_1(l_currentTime) {
        return true
    }
    isTimeSince_2(l_delay, l_currentTime) {
        return true
    }
}


