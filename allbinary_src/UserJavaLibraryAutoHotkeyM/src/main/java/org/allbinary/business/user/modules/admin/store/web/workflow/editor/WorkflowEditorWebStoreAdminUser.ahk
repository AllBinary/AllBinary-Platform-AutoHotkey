; Generated Code Do Not Modify
; package org.allbinary.business.user.modules.admin.store.web.workflow.editor

class WorkflowEditorWebStoreAdminUser extends User {

    initFields_WorkflowEditorWebStoreAdminUser() {
    }
    jinit_WorkflowEditorWebStoreAdminUser_0() {
        this.jinit_User_0()
        this.initFields_WorkflowEditorWebStoreAdminUser()
        return this
    }
    jinit_WorkflowEditorWebStoreAdminUser_1(l_userHashMap) {
        this.jinit_User_1(l_userHashMap)
        this.initFields_WorkflowEditorWebStoreAdminUser()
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


