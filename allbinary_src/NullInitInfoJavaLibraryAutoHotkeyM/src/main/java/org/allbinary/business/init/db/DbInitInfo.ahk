; Generated Code Do Not Modify
; package org.allbinary.business.init.db

class DbInitInfo extends DbConnectionInfo {

    initFields_DbInitInfo() {
    }
    jinit_DbInitInfo_2(l_initFileName, l_read) {
        this.jinit_DbConnectionInfo_0()
        this.initFields_DbInitInfo()
        return this
    }
    getUrl_0() {
        l_url := super.getUrl_0()
        PreLogUtil.put_3(("Url: " . l_url), this, "getUrl")
        return l_url
    }
    write_0() {
    }
    load_0() {
    }
    setHasRead_1(l_value) {
    }
}


