; Generated Code Do Not Modify
; package org.allbinary.business.init.db

class UserDbInitInfo extends DbInitInfo {
    static f_INITFILE := "userdbinitdata.dat"

    initFields_UserDbInitInfo() {
    }
    jinit_UserDbInitInfo_0() {
        this.jinit_DbInitInfo_2(UserDbInitInfo.f_INITFILE, true)
        this.initFields_UserDbInitInfo()
        return this
    }
    jinit_UserDbInitInfo_1(l_read) {
        this.jinit_DbInitInfo_2(UserDbInitInfo.f_INITFILE, l_read)
        this.initFields_UserDbInitInfo()
        return this
    }
}


