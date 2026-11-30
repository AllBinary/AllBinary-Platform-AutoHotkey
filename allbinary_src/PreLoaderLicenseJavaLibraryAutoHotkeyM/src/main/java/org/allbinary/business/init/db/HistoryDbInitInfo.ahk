; Generated Code Do Not Modify
; package org.allbinary.business.init.db

class HistoryDbInitInfo extends DbInitInfo {
    static f_INITFILE := "historydbinitdata.dat"

    initFields_HistoryDbInitInfo() {
    }
    jinit_HistoryDbInitInfo_0() {
        this.jinit_DbInitInfo_2(HistoryDbInitInfo.f_INITFILE, true)
        this.initFields_HistoryDbInitInfo()
        return this
    }
    jinit_HistoryDbInitInfo_1(l_read) {
        this.jinit_DbInitInfo_2(HistoryDbInitInfo.f_INITFILE, l_read)
        this.initFields_HistoryDbInitInfo()
        return this
    }
}


