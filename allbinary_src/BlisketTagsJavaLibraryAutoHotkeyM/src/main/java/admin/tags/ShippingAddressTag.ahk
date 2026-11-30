; Generated Code Do Not Modify
; package admin.tags

class ShippingAddressTag extends TableTag {
    f_logUtil := JNull
    f_value := JNull

    initFields_ShippingAddressTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_ShippingAddressTag_0() {
        this.jinit_TableTag_0()
        this.initFields_ShippingAddressTag()
        this.setTagHelperFactory_1(ShippingAddressHelperFactory().jinit_ShippingAddressHelperFactory_0())
        this.setTagRequestHelperFactory_1(ShippingAddressHelperFactory().jinit_ShippingAddressHelperFactory_0())
        return this
    }
    setValue_1(l_value) {
        this.f_value := l_value
    }
    set_0() {
        try {
            l_anyType := ShippingAddressHelperFactory().jinit_ShippingAddressHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.f_pageContext)
            l_addressHelperClass := JR.getClass(l_anyType)
            l_method := l_addressHelperClass.getMethod_2("set", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN70025e {
            jcaughtN70025 := JR.caught(jcaughtN70025e)
            if (JR.instanceOf(jcaughtN70025, "LicensingException")) {
                l_e := jcaughtN70025
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN70025, "Exception")) {
                l_e := jcaughtN70025
            l_error := "Failed to set Shipping Address"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "set()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70025
            }
        }
    }
    setToBillingAddress_0() {
        try {
            l_anyType := ShippingAddressHelperFactory().jinit_ShippingAddressHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.f_pageContext)
            l_addressHelperClass := JR.getClass(l_anyType)
            l_method := l_addressHelperClass.getMethod_2("setToBillingAddress", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN70563e {
            jcaughtN70563 := JR.caught(jcaughtN70563e)
            if (JR.instanceOf(jcaughtN70563, "LicensingException")) {
                l_e := jcaughtN70563
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN70563, "Exception")) {
                l_e := jcaughtN70563
            l_error := "Failed Setting Shipping address to Billing Address"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "setShippingAddressToBillingAddress()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70563
            }
        }
    }
    doStartTag_0() {
        try {
            if (this.isEnabled_0()) {
                if ((this.getCommand_0() != JNull)) {
                    if ((this.getCommand_0().compareTo_1(ShippingAddressData.f_SELECT) == 0)) {
                        this.set_0()
                        return this.f_EVAL_BODY_INCLUDE
                    } else if ((this.getCommand_0().compareTo_1(ShippingAddressData.f_SETTOBILLINGADDRESS) == 0)) {
                        this.setToBillingAddress_0()
                    } else {
                        return super.doStartTag_0()
                    }
                }
            }
            return JR.getStatic(ShippingAddressTag, "f_SKIP_BODY")
        } catch Any as jcaughtN71101e {
            jcaughtN71101 := JR.caught(jcaughtN71101e)
            if (JR.instanceOf(jcaughtN71101, "LicensingException")) {
                l_e := jcaughtN71101
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(ShippingAddressTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN71101, "Exception")) {
                l_e := jcaughtN71101
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(ShippingAddressTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN71101
            }
        }
    }
}


