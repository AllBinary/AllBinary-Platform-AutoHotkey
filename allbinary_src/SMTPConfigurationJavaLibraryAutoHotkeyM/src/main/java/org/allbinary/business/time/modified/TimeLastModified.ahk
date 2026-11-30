; Generated Code Do Not Modify
; package org.allbinary.business.time.modified

class TimeLastModified extends Time {

    initFields_TimeLastModified() {
    }
    jinit_TimeLastModified_1_String(l_time) {
        this.jinit_Time_1(Long.parseLong_1(l_time))
        this.initFields_TimeLastModified()
        return this
    }
    jinit_TimeLastModified_1_long(l_time) {
        this.jinit_Time_1(l_time)
        this.initFields_TimeLastModified()
        return this
    }
    jinit_TimeLastModified_1(a1) {
        if (JR.isInt(a1))
            return this.jinit_TimeLastModified_1_long(a1)
        if (JR.isStr(a1))
            return this.jinit_TimeLastModified_1_String(a1)
        return this.jinit_TimeLastModified_1_long(a1)
    }
}


