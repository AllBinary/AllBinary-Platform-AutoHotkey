; Generated Code Do Not Modify
; package tags.generic.shipping

class ShippingMethodsTag extends StoreValidationTransformTag {

    initFields_ShippingMethodsTag() {
    }
    jinit_ShippingMethodsTag_0() {
        this.jinit_StoreValidationTransformTag_0()
        this.initFields_ShippingMethodsTag()
        return this
    }
    doStartTag_0() {
        try {
            if ((this.getCommand_0() != JNull)) {
                this.setName_1("Basic Shipping View")
                this.setObjectFile_1("views.generic.shipping.ValidationView")
                if ((this.getCommand_0().compareTo_1(GLOBALS2.f_VIEW) == 0)) {
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1(("No Such View Command: " . JR.str(this.getCommand_0()))))
                }
                return super.doStartTag_0()
            }
            throw JR.throwable(Exception().jinit_Exception_1("Command Null"))
        } catch Any as jcaughtN67445e {
            jcaughtN67445 := JR.caught(jcaughtN67445e)
            if (JR.instanceOf(jcaughtN67445, "LicensingException")) {
                l_e := jcaughtN67445
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(ShippingMethodsTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN67445, "Exception")) {
                l_e := jcaughtN67445
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(ShippingMethodsTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN67445
            }
        }
    }
}


