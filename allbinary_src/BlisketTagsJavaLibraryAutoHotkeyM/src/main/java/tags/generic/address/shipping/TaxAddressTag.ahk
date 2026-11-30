; Generated Code Do Not Modify
; package tags.generic.address.shipping

class TaxAddressTag extends StoreValidationTransformTag {

    initFields_TaxAddressTag() {
    }
    jinit_TaxAddressTag_0() {
        this.jinit_StoreValidationTransformTag_0()
        this.initFields_TaxAddressTag()
        return this
    }
    doStartTag_0() {
        try {
            if ((this.getCommand_0() != JNull)) {
                if ((this.getCommand_0().compareTo_1(GLOBALS2.f_VIEW) == 0)) {
                    this.setName_1("Basic Shipping Address View")
                    this.setObjectFile_1("views.generic.address.shipping.TaxValidationView")
                } else if ((this.getCommand_0().compareTo_1(GLOBALS2.f_NEW) == 0)) {
                    this.setName_1("Basic Shipping Address View")
                    this.setObjectFile_1("views.generic.address.shipping.NewValidationView")
                } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_INSERT) == 0)) {
                    this.setName_1("Basic Shipping Address View")
                    this.setObjectFile_1("views.generic.address.shipping.AddTaxValidationView")
                } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_UPDATE) == 0)) {
                    this.setName_1("Basic Shipping Address View")
                    this.setObjectFile_1("views.generic.address.shipping.UpdateTaxValidationView")
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1(("No Such View Command: " . JR.str(this.getCommand_0()))))
                }
                return super.doStartTag_0()
            }
            throw JR.throwable(Exception().jinit_Exception_1("Command Null"))
        } catch Any as jcaughtN67450e {
            jcaughtN67450 := JR.caught(jcaughtN67450e)
            if (JR.instanceOf(jcaughtN67450, "LicensingException")) {
                l_e := jcaughtN67450
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(TaxAddressTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN67450, "Exception")) {
                l_e := jcaughtN67450
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(TaxAddressTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN67450
            }
        }
    }
}


