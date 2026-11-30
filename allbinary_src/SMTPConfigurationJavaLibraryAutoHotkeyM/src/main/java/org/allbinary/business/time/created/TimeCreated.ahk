; Generated Code Do Not Modify
; package org.allbinary.business.time.created

class TimeCreated extends Time {

    initFields_TimeCreated() {
    }
    jinit_TimeCreated_1_String(l_time) {
        this.jinit_Time_1(Long.parseLong_1(l_time))
        this.initFields_TimeCreated()
        return this
    }
    jinit_TimeCreated_1_long(l_time) {
        this.jinit_Time_1(l_time)
        this.initFields_TimeCreated()
        return this
    }
    jinit_TimeCreated_1(a1) {
        if (JR.isInt(a1))
            return this.jinit_TimeCreated_1_long(a1)
        if (JR.isStr(a1))
            return this.jinit_TimeCreated_1_String(a1)
        return this.jinit_TimeCreated_1_long(a1)
    }
}


