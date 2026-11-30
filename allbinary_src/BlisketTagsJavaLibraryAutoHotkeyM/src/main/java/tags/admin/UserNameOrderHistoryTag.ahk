; Generated Code Do Not Modify
; package tags.admin

class UserNameOrderHistoryTag extends StoreValidationTransformTag {
    f_status := JNull

    initFields_UserNameOrderHistoryTag() {
    }
    jinit_UserNameOrderHistoryTag_0() {
        this.jinit_StoreValidationTransformTag_0()
        this.initFields_UserNameOrderHistoryTag()
        return this
    }
    setStatus_1(l_value) {
        this.f_status := l_value
    }
    doStartTag_0() {
        try {
            this.setName_1("Range Order History View")
            this.setObjectFile_1("views.admin.orderhistory.UserNameOrderHistoryView")
            if ((this.getCommand_0() != JNull)) {
                if ((this.getCommand_0().compareTo_1(GLOBALS2.f_VIEW) == 0)) {
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1(("No Such View Command: " . JR.str(this.getCommand_0()))))
                }
                return super.doStartTag_0()
            }
            throw JR.throwable(Exception().jinit_Exception_1("Command Null"))
        } catch Any as jcaughtN67512e {
            jcaughtN67512 := JR.caught(jcaughtN67512e)
            if (JR.instanceOf(jcaughtN67512, "Exception")) {
                l_e := jcaughtN67512
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(UserNameOrderHistoryTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN67512
            }
        }
    }
}


