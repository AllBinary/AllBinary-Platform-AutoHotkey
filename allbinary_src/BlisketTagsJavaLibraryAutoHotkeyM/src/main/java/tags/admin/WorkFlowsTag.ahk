; Generated Code Do Not Modify
; package tags.admin

class WorkFlowsTag extends StoreValidationTransformTag {

    initFields_WorkFlowsTag() {
    }
    jinit_WorkFlowsTag_0() {
        this.jinit_StoreValidationTransformTag_0()
        this.initFields_WorkFlowsTag()
        return this
    }
    doStartTag_0() {
        try {
            if ((this.getCommand_0() != JNull)) {
                if ((this.getCommand_0().compareTo_1(GLOBALS2.f_NEW) == 0)) {
                    this.setName_1("New WorkFlow View")
                    this.setObjectFile_1("views.admin.workflow.NewView")
                } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_INSERT) == 0)) {
                    this.setName_1("Add Validation WorkFlow View")
                    this.setObjectFile_1("views.admin.workflow.AddValidationView")
                } else if ((this.getCommand_0().compareTo_1(GLOBALS2.f_VIEW) == 0)) {
                    this.setName_1("Validation WorkFlow View")
                    this.setObjectFile_1("views.admin.workflow.WorkflowsValidationView")
                } else if ((this.getCommand_0().compareTo_1(GLOBALS2.f_EDIT) == 0)) {
                    this.setName_1("Validation WorkFlow View")
                    this.setObjectFile_1("views.admin.workflow.EditValidationView")
                } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_UPDATE) == 0)) {
                    this.setName_1("Update Validation WorkFlow View")
                    this.setObjectFile_1("views.admin.workflow.UpdateValidationView")
                } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_DELETE) == 0)) {
                    this.setName_1("Delete Validation WorkFlow View")
                    this.setObjectFile_1("views.admin.workflow.DeleteValidationView")
                } else if ((this.getCommand_0().compareTo_1(GLOBALS2.f_BACKUP) == 0)) {
                    throw JR.throwable(Exception().jinit_Exception_1("View not implemented"))
                } else if ((this.getCommand_0().compareTo_1(GLOBALS2.f_RESTORE) == 0)) {
                    throw JR.throwable(Exception().jinit_Exception_1("View not implemented"))
                } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_DROP) == 0)) {
                    throw JR.throwable(Exception().jinit_Exception_1("View not implemented"))
                } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_CREATE) == 0)) {
                    throw JR.throwable(Exception().jinit_Exception_1("View not implemented"))
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1(("No Such View Command: " . JR.str(this.getCommand_0()))))
                }
                return super.doStartTag_0()
            }
            throw JR.throwable(Exception().jinit_Exception_1("Command Null"))
        } catch Any as jcaughtN67377e {
            jcaughtN67377 := JR.caught(jcaughtN67377e)
            if (JR.instanceOf(jcaughtN67377, "Exception")) {
                l_e := jcaughtN67377
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(WorkFlowsTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN67377
            }
        }
    }
}


