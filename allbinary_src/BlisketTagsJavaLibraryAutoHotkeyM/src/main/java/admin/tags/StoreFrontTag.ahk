; Generated Code Do Not Modify
; package admin.tags

class StoreFrontTag extends CustomTagSupport {
    f_logUtil := JNull
    f_command := JNull
    f_storeName := JNull
    f_propertiesHashMap := JNull

    initFields_StoreFrontTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_StoreFrontTag_0() {
        this.jinit_CustomTagSupport_0()
        this.initFields_StoreFrontTag()
        return this
    }
    setCommand_1(l_command) {
        this.f_command := l_command
    }
    setStoreName_1(l_value) {
        this.f_storeName := l_value
    }
    getCurrentLocation_0() {
        try {
            l_anyType := StoreFrontHelperFactory().jinit_StoreFrontHelperFactory_0().getInstance_2(this.f_propertiesHashMap, this.f_pageContext)
            l_method := JR.getClass(l_anyType).getMethod_2("getCurrentLocation", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN70919e {
            jcaughtN70919 := JR.caught(jcaughtN70919e)
            if (JR.instanceOf(jcaughtN70919, "LicensingException")) {
                l_e := jcaughtN70919
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN70919, "Exception")) {
                l_e := jcaughtN70919
            l_error := "Failed to retrieve current location"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getCurrentLocation()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70919
            }
        }
    }
    getCurrentHomeLocation_0() {
        try {
            l_anyType := StoreFrontHelperFactory().jinit_StoreFrontHelperFactory_0().getInstance_2(this.f_propertiesHashMap, this.f_pageContext)
            l_method := JR.getClass(l_anyType).getMethod_2("getCurrentHomeLocation", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN71422e {
            jcaughtN71422 := JR.caught(jcaughtN71422e)
            if (JR.instanceOf(jcaughtN71422, "LicensingException")) {
                l_e := jcaughtN71422
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN71422, "Exception")) {
                l_e := jcaughtN71422
            l_error := "Failed to retrieve current home location"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getCurrentHomeLocation()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN71422
            }
        }
    }
    doStartTag_0() {
        try {
            if ((this.f_command != JNull)) {
                this.f_propertiesHashMap := StdUtil.getInstance_0().createHashMap_0()
                this.f_propertiesHashMap.put_2(StoreFrontData.getInstance_0().f_NAME, this.f_storeName)
                if ((this.f_command.compareTo_1(GLOBALS2.f_GETCURRENTLOCATION) == 0)) {
                    this.f_pageContext.getOut_0().print_1(this.getCurrentLocation_0())
                } else if ((this.f_command.compareTo_1(GLOBALS2.f_GETCURRENTHOMELOCATION) == 0)) {
                    this.f_pageContext.getOut_0().print_1(this.getCurrentHomeLocation_0())
                }
            }
            return JR.getStatic(StoreFrontTag, "f_SKIP_BODY")
        } catch Any as jcaughtN71925e {
            jcaughtN71925 := JR.caught(jcaughtN71925e)
            if (JR.instanceOf(jcaughtN71925, "LicensingException")) {
                l_e := jcaughtN71925
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(StoreFrontTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN71925, "Exception")) {
                l_e := jcaughtN71925
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(StoreFrontTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN71925
            }
        }
    }
}


