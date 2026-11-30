; Generated Code Do Not Modify
; package admin.tags

class QuoteRequestTag extends TableTag {
    f_logUtil := JNull
    f_storeName := JNull

    initFields_QuoteRequestTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_QuoteRequestTag_0() {
        this.jinit_TableTag_0()
        this.initFields_QuoteRequestTag()
        this.setTagHelperFactory_1(QuoteHelperFactory().jinit_QuoteHelperFactory_0())
        this.setTagRequestHelperFactory_1(QuoteRequestHelperFactory().jinit_QuoteRequestHelperFactory_0())
        return this
    }
    setStoreName_1(l_storeName) {
        this.f_storeName := l_storeName
    }
    email_0() {
        try {
            l_anyType := QuoteHelperFactory().jinit_QuoteHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.f_pageContext)
            l_helperClass := JR.getClass(l_anyType)
            l_method := l_helperClass.getMethod_2("email", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN70179e {
            jcaughtN70179 := JR.caught(jcaughtN70179e)
            if (JR.instanceOf(jcaughtN70179, "LicensingException")) {
                l_e := jcaughtN70179
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN70179, "Exception")) {
                l_e := jcaughtN70179
            l_error := "Failed to send QuoteRequest emails"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "sendEmail()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70179
            }
        }
    }
    doStartTag_0() {
        try {
            if ((this.getCommand_0() != JNull)) {
                this.getPropertiesHashMap_0().put_2(StoreFrontData.getInstance_0().f_NAME, this.f_storeName)
                if ((this.getCommand_0().compareTo_1("EMAIL") == 0)) {
                    this.email_0()
                    return this.f_EVAL_BODY_INCLUDE
                } else {
                    return super.doStartTag_0()
                }
            }
            return JR.getStatic(QuoteRequestTag, "f_SKIP_BODY")
        } catch Any as jcaughtN70714e {
            jcaughtN70714 := JR.caught(jcaughtN70714e)
            if (JR.instanceOf(jcaughtN70714, "LicensingException")) {
                l_e := jcaughtN70714
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(QuoteRequestTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN70714, "Exception")) {
                l_e := jcaughtN70714
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(QuoteRequestTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN70714
            }
        }
    }
}


