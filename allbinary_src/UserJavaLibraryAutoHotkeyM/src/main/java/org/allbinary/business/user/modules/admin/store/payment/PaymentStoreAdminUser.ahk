; Generated Code Do Not Modify
; package org.allbinary.business.user.modules.admin.store.payment

class PaymentStoreAdminUser extends User {

    initFields_PaymentStoreAdminUser() {
    }
    jinit_PaymentStoreAdminUser_0() {
        this.jinit_User_0()
        this.initFields_PaymentStoreAdminUser()
        return this
    }
    jinit_PaymentStoreAdminUser_1(l_userHashMap) {
        this.jinit_User_1(l_userHashMap)
        this.initFields_PaymentStoreAdminUser()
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


