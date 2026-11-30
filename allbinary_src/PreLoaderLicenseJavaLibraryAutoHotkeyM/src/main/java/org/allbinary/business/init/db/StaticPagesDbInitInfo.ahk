; Generated Code Do Not Modify
; package org.allbinary.business.init.db

class StaticPagesDbInitInfo extends DbInitInfo {
    static f_INITFILE := "staticpagesbinitdata.dat"

    initFields_StaticPagesDbInitInfo() {
    }
    jinit_StaticPagesDbInitInfo_0() {
        this.jinit_DbInitInfo_2(StaticPagesDbInitInfo.f_INITFILE, true)
        this.initFields_StaticPagesDbInitInfo()
        return this
    }
    jinit_StaticPagesDbInitInfo_1(l_read) {
        this.jinit_DbInitInfo_2(StaticPagesDbInitInfo.f_INITFILE, l_read)
        this.initFields_StaticPagesDbInitInfo()
        return this
    }
}


