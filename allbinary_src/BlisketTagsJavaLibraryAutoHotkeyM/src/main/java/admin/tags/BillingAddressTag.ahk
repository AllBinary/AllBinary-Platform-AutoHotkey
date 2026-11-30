; Generated Code Do Not Modify
; package admin.tags

class BillingAddressTag extends TableTag {
    f_logUtil := JNull
    f_value := JNull

    initFields_BillingAddressTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_BillingAddressTag_0() {
        this.jinit_TableTag_0()
        this.initFields_BillingAddressTag()
        this.setTagHelperFactory_1(BillingAddressHelperFactory().jinit_BillingAddressHelperFactory_0())
        this.setTagRequestHelperFactory_1(BillingAddressHelperFactory().jinit_BillingAddressHelperFactory_0())
        return this
    }
    setValue_1(l_value) {
        this.f_value := l_value
    }
    set_0() {
        try {
            l_anyType := BillingAddressHelperFactory().jinit_BillingAddressHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.f_pageContext)
            l_addressHelperClass := JR.getClass(l_anyType)
            l_method := l_addressHelperClass.getMethod_2("set", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN70035e {
            jcaughtN70035 := JR.caught(jcaughtN70035e)
            if (JR.instanceOf(jcaughtN70035, "LicensingException")) {
                l_e := jcaughtN70035
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN70035, "Exception")) {
                l_e := jcaughtN70035
            l_error := "Failed to set billing Address"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "set()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70035
            }
        }
    }
    setToShippingAddress_0() {
        try {
            l_anyType := BillingAddressHelperFactory().jinit_BillingAddressHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.f_pageContext)
            l_addressHelperClass := JR.getClass(l_anyType)
            l_method := l_addressHelperClass.getMethod_2("setToShippingAddress", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN70573e {
            jcaughtN70573 := JR.caught(jcaughtN70573e)
            if (JR.instanceOf(jcaughtN70573, "LicensingException")) {
                l_e := jcaughtN70573
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN70573, "Exception")) {
                l_e := jcaughtN70573
            l_error := "Failed to Set Billing address to Shipping Address"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "setToShippingAddress()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70573
            }
        }
    }
    doStartTag_0() {
        try {
            if (this.isEnabled_0()) {
                if ((this.getCommand_0() != JNull)) {
                    if ((this.getCommand_0().compareTo_1(BillingAddressData.f_SELECT) == 0)) {
                        this.set_0()
                        return this.f_EVAL_BODY_INCLUDE
                    } else if ((this.getCommand_0().compareTo_1(BillingAddressData.f_SETTOSHIPPINGADDRESS) == 0)) {
                        this.setToShippingAddress_0()
                    } else {
                        return super.doStartTag_0()
                    }
                }
            }
            return JR.getStatic(BillingAddressTag, "f_SKIP_BODY")
        } catch Any as jcaughtN71111e {
            jcaughtN71111 := JR.caught(jcaughtN71111e)
            if (JR.instanceOf(jcaughtN71111, "LicensingException")) {
                l_e := jcaughtN71111
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(BillingAddressTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN71111, "Exception")) {
                l_e := jcaughtN71111
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(BillingAddressTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN71111
            }
        }
    }
}


