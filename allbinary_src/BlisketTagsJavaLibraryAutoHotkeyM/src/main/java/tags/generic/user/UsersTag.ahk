; Generated Code Do Not Modify
; package tags.generic.user

class UsersTag extends StoreValidationTransformTag {
    f_role := JNull

    initFields_UsersTag() {
    }
    jinit_UsersTag_0() {
        this.jinit_StoreValidationTransformTag_0()
        this.initFields_UsersTag()
        return this
    }
    setRole_1(l_value) {
        this.f_role := l_value
    }
    doStartTag_0() {
        try {
            this.setName_1("Generic Users View")
            this.setObjectFile_1("views.generic.user.UsersValidationView")
            if ((this.getCommand_0() != JNull)) {
                this.getPropertiesHashMap_0().put_2(UserRoleData.f_NAME, this.f_role)
                if ((this.getCommand_0().compareTo_1(GLOBALS2.f_VIEW) == 0)) {
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1(("No Such View Command: " . JR.str(this.getCommand_0()))))
                }
                return super.doStartTag_0()
            }
            throw JR.throwable(Exception().jinit_Exception_1("Command Null"))
        } catch Any as jcaughtN67548e {
            jcaughtN67548 := JR.caught(jcaughtN67548e)
            if (JR.instanceOf(jcaughtN67548, "Exception")) {
                l_e := jcaughtN67548
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(UsersTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN67548
            }
        }
    }
}


