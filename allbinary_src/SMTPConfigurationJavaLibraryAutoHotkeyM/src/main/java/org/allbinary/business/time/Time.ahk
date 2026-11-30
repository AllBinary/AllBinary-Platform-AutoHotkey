; Generated Code Do Not Modify
; package org.allbinary.business.time

class Time extends JObject {
    f_timeLong := JNull

    initFields_Time() {
    }
    jinit_Time_1_String(l_time) {
        this.jinit_JObject_0()
        this.initFields_Time()
        this.f_timeLong := l_time
        return this
    }
    jinit_Time_1_long(l_time) {
        this.jinit_JObject_0()
        this.initFields_Time()
        this.f_timeLong := l_time
        return this
    }
    getLong_0() {
        return this.f_timeLong
    }
    getlong_0() {
        return this.f_timeLong.longValue_0()
    }
    toString_0() {
        return this.getLong_0().toString_0()
    }
    jinit_Time_1(a1) {
        if (JR.isInt(a1))
            return this.jinit_Time_1_long(a1)
        if (JR.isStr(a1))
            return this.jinit_Time_1_String(a1)
        return this.jinit_Time_1_long(a1)
    }
}


