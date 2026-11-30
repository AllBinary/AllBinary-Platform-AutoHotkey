; Generated Code Do Not Modify
; package tags.generic.payment

class PaymentTag extends StoreValidationTransformTag {

    initFields_PaymentTag() {
    }
    jinit_PaymentTag_0() {
        this.jinit_StoreValidationTransformTag_0()
        this.initFields_PaymentTag()
        return this
    }
    doStartTag_0() {
        try {
            this.setName_1("Basic Payment View")
            this.setObjectFile_1("views.generic.payment.ValidationView")
            if ((this.getCommand_0() != JNull)) {
                if ((((this.getCommand_0().compareTo_1(PaymentData.f_VIEW) == 0) || (this.getCommand_0().compareTo_1(PaymentData.f_CHANGE) == 0)) || (this.getCommand_0().compareTo_1(PaymentData.f_ADDNEW) == 0))) {
                } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_INSERT) == 0)) {
                } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_DELETE) == 0)) {
                    return this.f_EVAL_BODY_INCLUDE
                } else if ((this.getCommand_0().compareTo_1(PaymentData.f_SELECT) == 0)) {
                    return this.f_EVAL_BODY_INCLUDE
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1(("No Such View Command: " . JR.str(this.getCommand_0()))))
                }
                return super.doStartTag_0()
            }
            throw JR.throwable(Exception().jinit_Exception_1("Command Null"))
        } catch Any as jcaughtN67534e {
            jcaughtN67534 := JR.caught(jcaughtN67534e)
            if (JR.instanceOf(jcaughtN67534, "LicensingException")) {
                l_e := jcaughtN67534
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(PaymentTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN67534, "Exception")) {
                l_e := jcaughtN67534
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(PaymentTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN67534
            }
        }
    }
}


