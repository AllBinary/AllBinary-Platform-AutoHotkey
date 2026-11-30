; Generated Code Do Not Modify
; package org.allbinary.business.user.modules.admin.store.web.view.editor

class ViewEditorWebStoreAdminUser extends User {

    initFields_ViewEditorWebStoreAdminUser() {
    }
    jinit_ViewEditorWebStoreAdminUser_0() {
        this.jinit_User_0()
        this.initFields_ViewEditorWebStoreAdminUser()
        return this
    }
    jinit_ViewEditorWebStoreAdminUser_1(l_userHashMap) {
        this.jinit_User_1(l_userHashMap)
        this.initFields_ViewEditorWebStoreAdminUser()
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


