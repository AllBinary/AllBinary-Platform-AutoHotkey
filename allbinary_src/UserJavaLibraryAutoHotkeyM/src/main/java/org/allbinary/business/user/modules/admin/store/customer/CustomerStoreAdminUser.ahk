; Generated Code Do Not Modify
; package org.allbinary.business.user.modules.admin.store.customer

class CustomerStoreAdminUser extends User {

    initFields_CustomerStoreAdminUser() {
    }
    jinit_CustomerStoreAdminUser_0() {
        this.jinit_User_0()
        this.initFields_CustomerStoreAdminUser()
        return this
    }
    jinit_CustomerStoreAdminUser_1(l_userHashMap) {
        this.jinit_User_1(l_userHashMap)
        this.initFields_CustomerStoreAdminUser()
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


