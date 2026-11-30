; Generated Code Do Not Modify
; package tags.generic.user

class UserTag extends StoreValidationTransformTag {
    f_role := JNull

    initFields_UserTag() {
    }
    jinit_UserTag_0() {
        this.jinit_StoreValidationTransformTag_0()
        this.initFields_UserTag()
        return this
    }
    setRole_1(l_value) {
        this.f_role := l_value
        this.getPropertiesHashMap_0().put_2(UserRoleData.f_NAME, this.f_role)
    }
    doStartTag_0() {
        try {
            if ((this.getCommand_0() != JNull)) {
                if ((this.getCommand_0().compareTo_1((GLOBALS2.f_EDIT . GLOBALS2.f_EDIT)) == 0)) {
                    this.setName_1("Edit Session Validation User View - i.e. User Profile Edit")
                    this.setObjectFile_1("views.generic.user.EditValidationView")
                }
                if ((this.getCommand_0().compareTo_1(GLOBALS2.f_NEW) == 0)) {
                    this.setName_1("New User View")
                    this.setObjectFile_1("views.generic.user.NewUserView")
                } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_INSERT) == 0)) {
                    this.setName_1("Add Validation User View")
                    this.setObjectFile_1("views.generic.user.AddValidationUserView")
                } else if ((this.getCommand_0().compareTo_1(GLOBALS2.f_VIEW) == 0)) {
                    this.setName_1("Validation User View")
                    this.setObjectFile_1("views.generic.user.ViewValidationUserView")
                } else if ((this.getCommand_0().compareTo_1(GLOBALS2.f_EDIT) == 0)) {
                    this.setName_1("Validation User View")
                    this.setObjectFile_1("views.generic.user.EditValidationUserView")
                } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_UPDATE) == 0)) {
                    this.setName_1("Update Validation User View")
                    this.setObjectFile_1("views.generic.user.UpdateValidationUserView")
                } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_DELETE) == 0)) {
                    this.setName_1("Delete Validation User View")
                    this.setObjectFile_1("views.generic.user.DeleteValidationUserView")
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
        } catch Any as jcaughtN67884e {
            jcaughtN67884 := JR.caught(jcaughtN67884e)
            if (JR.instanceOf(jcaughtN67884, "Exception")) {
                l_e := jcaughtN67884
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(UserTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN67884
            }
        }
    }
}


