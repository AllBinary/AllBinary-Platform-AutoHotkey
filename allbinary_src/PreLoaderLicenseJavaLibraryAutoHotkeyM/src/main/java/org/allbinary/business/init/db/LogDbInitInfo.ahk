; Generated Code Do Not Modify
; package org.allbinary.business.init.db

class LogDbInitInfo extends DbInitInfo {
    static f_INITFILE := "logdbinitdata.dat"

    initFields_LogDbInitInfo() {
    }
    jinit_LogDbInitInfo_0() {
        this.jinit_DbInitInfo_2(LogDbInitInfo.f_INITFILE, true)
        this.initFields_LogDbInitInfo()
        return this
    }
    jinit_LogDbInitInfo_1(l_read) {
        this.jinit_DbInitInfo_2(LogDbInitInfo.f_INITFILE, l_read)
        this.initFields_LogDbInitInfo()
        return this
    }
}


