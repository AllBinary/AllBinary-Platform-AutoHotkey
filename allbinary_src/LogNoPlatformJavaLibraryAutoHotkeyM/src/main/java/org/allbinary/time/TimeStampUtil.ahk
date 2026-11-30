; Generated Code Do Not Modify
; package org.allbinary.time

class TimeStampUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TimeStampUtil")
            return
        TimeStampUtil.f_instance := TimeStampUtil().jinit_TimeStampUtil_0()
    }

    initFields_TimeStampUtil() {
    }
    static getInstance_0() {
        return TimeStampUtil.f_instance
    }
    jinit_TimeStampUtil_0() {
        this.jinit_JObject_0()
        this.initFields_TimeStampUtil()
        return this
    }
    getAsString_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
}


