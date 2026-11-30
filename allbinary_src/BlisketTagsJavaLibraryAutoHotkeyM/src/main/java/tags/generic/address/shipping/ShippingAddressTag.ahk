; Generated Code Do Not Modify
; package tags.generic.address.shipping

class ShippingAddressTag extends StoreValidationTransformTag {
    f_value := JNull

    initFields_ShippingAddressTag() {
    }
    jinit_ShippingAddressTag_0() {
        this.jinit_StoreValidationTransformTag_0()
        this.initFields_ShippingAddressTag()
        return this
    }
    doStartTag_0() {
        try {
            if ((this.getCommand_0() != JNull)) {
                if ((this.getCommand_0().compareTo_1(GLOBALS2.f_VIEW) == 0)) {
                    this.setName_1("Basic Shipping Address View")
                    this.setObjectFile_1("views.generic.address.shipping.ViewShippingAddressesView")
                } else if ((this.getCommand_0().compareTo_1(GLOBALS2.f_EDIT) == 0)) {
                    this.setName_1("Basic Shipping Address View")
                    this.setObjectFile_1("views.generic.address.shipping.EditShippingAddressesView")
                } else if ((this.getCommand_0().compareTo_1(GLOBALS2.f_NEW) == 0)) {
                    this.setName_1("Basic Shipping Address View")
                    this.setObjectFile_1("views.generic.address.shipping.NewShippingAddressesView")
                } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_INSERT) == 0)) {
                    this.setName_1("Basic Shipping Address View")
                    this.setObjectFile_1("views.generic.address.shipping.AddShippingAddressesView")
                } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_DELETE) == 0)) {
                    this.setName_1("Basic Shipping Address View")
                    this.setObjectFile_1("views.generic.address.shipping.DeleteShippingAddressesView")
                } else if ((this.getCommand_0().compareTo_1(ShippingAddressData.f_SELECT) == 0)) {
                    this.setName_1("Basic Shipping Address View")
                    this.setObjectFile_1("views.generic.address.shipping.SelectShippingAddressesView")
                } else if ((this.getCommand_0().compareTo_1(ShippingAddressData.f_SETTOBILLINGADDRESS) == 0)) {
                    this.setName_1("Basic Shipping Address View")
                    this.setObjectFile_1("views.generic.address.shipping.SetShippingAddressesView")
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1(("No Such View Command: " . JR.str(this.getCommand_0()))))
                }
                return super.doStartTag_0()
            }
            throw JR.throwable(Exception().jinit_Exception_1("Command Null"))
        } catch Any as jcaughtN67885e {
            jcaughtN67885 := JR.caught(jcaughtN67885e)
            if (JR.instanceOf(jcaughtN67885, "LicensingException")) {
                l_e := jcaughtN67885
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(ShippingAddressTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN67885, "Exception")) {
                l_e := jcaughtN67885
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(ShippingAddressTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN67885
            }
        }
    }
}


