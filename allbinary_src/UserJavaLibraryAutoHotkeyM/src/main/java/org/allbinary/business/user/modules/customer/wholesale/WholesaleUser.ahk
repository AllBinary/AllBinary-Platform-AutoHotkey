; Generated Code Do Not Modify
; package org.allbinary.business.user.modules.customer.wholesale

class WholesaleUser extends User {

    initFields_WholesaleUser() {
    }
    jinit_WholesaleUser_0() {
        this.jinit_User_0()
        this.initFields_WholesaleUser()
        return this
    }
    jinit_WholesaleUser_1(l_userHashMap) {
        this.jinit_User_1(l_userHashMap)
        this.initFields_WholesaleUser()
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


