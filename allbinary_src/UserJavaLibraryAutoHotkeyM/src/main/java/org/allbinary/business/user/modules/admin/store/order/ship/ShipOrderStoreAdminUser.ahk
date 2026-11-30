; Generated Code Do Not Modify
; package org.allbinary.business.user.modules.admin.store.order.ship

class ShipOrderStoreAdminUser extends User {

    initFields_ShipOrderStoreAdminUser() {
    }
    jinit_ShipOrderStoreAdminUser_0() {
        this.jinit_User_0()
        this.initFields_ShipOrderStoreAdminUser()
        return this
    }
    jinit_ShipOrderStoreAdminUser_1(l_userHashMap) {
        this.jinit_User_1(l_userHashMap)
        this.initFields_ShipOrderStoreAdminUser()
        return this
    }
    validateSession_1(l_weblisketSession) {
        super.validateSession_1(l_weblisketSession)
        this.updateSession_1(l_weblisketSession)
    }
    updateSession_1(l_weblisketSession) {
        l_weblisketSession.setStoreName_1(this.getPermissions_0())
    }
}


