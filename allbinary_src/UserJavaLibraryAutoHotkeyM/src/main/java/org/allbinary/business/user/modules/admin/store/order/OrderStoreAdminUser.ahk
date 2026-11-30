; Generated Code Do Not Modify
; package org.allbinary.business.user.modules.admin.store.order

class OrderStoreAdminUser extends User {

    initFields_OrderStoreAdminUser() {
    }
    jinit_OrderStoreAdminUser_0() {
        this.jinit_User_0()
        this.initFields_OrderStoreAdminUser()
        return this
    }
    jinit_OrderStoreAdminUser_1(l_userHashMap) {
        this.jinit_User_1(l_userHashMap)
        this.initFields_OrderStoreAdminUser()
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


