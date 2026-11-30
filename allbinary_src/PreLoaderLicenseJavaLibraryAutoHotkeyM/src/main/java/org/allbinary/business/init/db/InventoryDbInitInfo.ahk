; Generated Code Do Not Modify
; package org.allbinary.business.init.db

class InventoryDbInitInfo extends DbInitInfo {
    static f_INITFILE := "inventorydbinitdata.dat"

    initFields_InventoryDbInitInfo() {
    }
    jinit_InventoryDbInitInfo_0() {
        this.jinit_DbInitInfo_2(InventoryDbInitInfo.f_INITFILE, true)
        this.initFields_InventoryDbInitInfo()
        return this
    }
    jinit_InventoryDbInitInfo_1(l_read) {
        this.jinit_DbInitInfo_2(InventoryDbInitInfo.f_INITFILE, l_read)
        this.initFields_InventoryDbInitInfo()
        return this
    }
}


