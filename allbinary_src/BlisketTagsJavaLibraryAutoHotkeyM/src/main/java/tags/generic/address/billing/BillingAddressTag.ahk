; Generated Code Do Not Modify
; package tags.generic.address.billing

class BillingAddressTag extends StoreValidationTransformTag {

    initFields_BillingAddressTag() {
    }
    jinit_BillingAddressTag_0() {
        this.jinit_StoreValidationTransformTag_0()
        this.initFields_BillingAddressTag()
        return this
    }
    doStartTag_0() {
        try {
            if ((this.getCommand_0() != JNull)) {
                if ((this.getCommand_0().compareTo_1(GLOBALS2.f_VIEW) == 0)) {
                    this.setName_1("Basic Billing Address View")
                    this.setObjectFile_1("views.generic.address.billing.ValidationView")
                } else if ((this.getCommand_0().compareTo_1(GLOBALS2.f_EDIT) == 0)) {
                    this.setName_1("Basic Billing Address View")
                    this.setObjectFile_1("views.generic.address.billing.EditValidationView")
                } else if ((this.getCommand_0().compareTo_1(GLOBALS2.f_NEW) == 0)) {
                    this.setName_1("Basic Billing Address View")
                    this.setObjectFile_1("views.generic.address.billing.NewValidationView")
                } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_INSERT) == 0)) {
                    this.setName_1("Basic Billing Address View")
                    this.setObjectFile_1("views.generic.address.billing.AddValidationView")
                } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_DELETE) == 0)) {
                    this.setName_1("Basic Billing Address View")
                    this.setObjectFile_1("views.generic.address.billing.DeleteValidationView")
                } else if ((this.getCommand_0().compareTo_1(BillingAddressData.f_SELECT) == 0)) {
                    this.setName_1("Basic Billing Address View")
                    this.setObjectFile_1("views.generic.address.billing.SelectValidationView")
                } else if ((this.getCommand_0().compareTo_1(BillingAddressData.f_SETTOSHIPPINGADDRESS) == 0)) {
                    this.setName_1("Basic Billing Address View")
                    this.setObjectFile_1("views.generic.address.billing.SetValidationView")
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1(("No Such View Command: " . JR.str(this.getCommand_0()))))
                }
                return super.doStartTag_0()
            }
            throw JR.throwable(Exception().jinit_Exception_1("Command Null"))
        } catch Any as jcaughtN67864e {
            jcaughtN67864 := JR.caught(jcaughtN67864e)
            if (JR.instanceOf(jcaughtN67864, "LicensingException")) {
                l_e := jcaughtN67864
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(BillingAddressTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN67864, "Exception")) {
                l_e := jcaughtN67864
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(BillingAddressTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN67864
            }
        }
    }
}


