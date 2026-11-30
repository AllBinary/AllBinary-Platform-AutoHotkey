; Generated Code Do Not Modify
; package tags.admin.payment.gateways

class ViewExistingTag extends StoreValidationTransformTag {

    initFields_ViewExistingTag() {
    }
    jinit_ViewExistingTag_0() {
        this.jinit_StoreValidationTransformTag_0()
        this.initFields_ViewExistingTag()
        return this
    }
    doStartTag_0() {
        try {
            if ((this.getCommand_0() != JNull)) {
                if ((this.getCommand_0().compareTo_1(GLOBALS2.f_VIEW) == 0)) {
                    this.setName_1("Validation User View")
                    this.setObjectFile_1("views.admin.payment.gateways.SelectExistingValidationView")
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1(("No Such View Command: " . JR.str(this.getCommand_0()))))
                }
                return super.doStartTag_0()
            }
            throw JR.throwable(Exception().jinit_Exception_1("Command Null"))
        } catch Any as jcaughtN67387e {
            jcaughtN67387 := JR.caught(jcaughtN67387e)
            if (JR.instanceOf(jcaughtN67387, "Exception")) {
                l_e := jcaughtN67387
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(ViewExistingTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN67387
            }
        }
    }
}


