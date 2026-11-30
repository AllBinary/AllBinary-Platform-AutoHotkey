; Generated Code Do Not Modify
; package org.allbinary.business.user.modules.admin.store.web.wizard

class WizardWebStoreAdminUser extends User {

    initFields_WizardWebStoreAdminUser() {
    }
    jinit_WizardWebStoreAdminUser_0() {
        this.jinit_User_0()
        this.initFields_WizardWebStoreAdminUser()
        return this
    }
    jinit_WizardWebStoreAdminUser_1(l_userHashMap) {
        this.jinit_User_1(l_userHashMap)
        this.initFields_WizardWebStoreAdminUser()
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


