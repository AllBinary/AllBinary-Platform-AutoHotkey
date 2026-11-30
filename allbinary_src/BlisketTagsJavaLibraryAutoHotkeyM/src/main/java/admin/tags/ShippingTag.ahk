; Generated Code Do Not Modify
; package admin.tags

class ShippingTag extends CustomTagSupport {
    f_logUtil := JNull
    f_command := JNull
    f_storeName := JNull
    f_propertiesHashMap := JNull

    initFields_ShippingTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_ShippingTag_0() {
        this.jinit_CustomTagSupport_0()
        this.initFields_ShippingTag()
        return this
    }
    setCommand_1(l_command) {
        this.f_command := l_command
    }
    setStoreName_1(l_value) {
        this.f_storeName := l_value
    }
    setShippingType_0() {
        try {
            l_anyType := ShippingHelperFactory().jinit_ShippingHelperFactory_0().getInstance_2(this.f_propertiesHashMap, this.f_pageContext)
            l_addressHelperClass := JR.getClass(l_anyType)
            l_method := l_addressHelperClass.getMethod_2("setShippingType", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN71211e {
            jcaughtN71211 := JR.caught(jcaughtN71211e)
            if (JR.instanceOf(jcaughtN71211, "LicensingException")) {
                l_e := jcaughtN71211
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN71211, "Exception")) {
                l_e := jcaughtN71211
            l_error := "Failed to view Shipping Type"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "setShippingType()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN71211
            }
        }
    }
    doStartTag_0() {
        try {
            if ((this.f_command != JNull)) {
                this.f_propertiesHashMap := StdUtil.getInstance_0().createHashMap_0()
                this.f_propertiesHashMap.put_2(StoreFrontData.getInstance_0().f_NAME, this.f_storeName)
                if ((this.f_command.compareTo_1(GLOBALS2.f_SETSHIPPINGTYPE) == 0)) {
                    this.setShippingType_0()
                }
            }
            return JR.getStatic(ShippingTag, "f_SKIP_BODY")
        } catch Any as jcaughtN71749e {
            jcaughtN71749 := JR.caught(jcaughtN71749e)
            if (JR.instanceOf(jcaughtN71749, "LicensingException")) {
                l_e := jcaughtN71749
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(ShippingTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN71749, "Exception")) {
                l_e := jcaughtN71749
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(ShippingTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN71749
            }
        }
    }
}


