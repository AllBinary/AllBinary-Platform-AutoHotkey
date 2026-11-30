; Generated Code Do Not Modify
; package admin.taghelpers

class QuoteRequestHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_QuoteRequestHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_QuoteRequestHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_QuoteRequestHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return QuoteRequestHelper().jinit_QuoteRequestHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN69479e {
            jcaughtN69479 := JR.caught(jcaughtN69479e)
            if (JR.instanceOf(jcaughtN69479, "Exception")) {
                l_e := jcaughtN69479
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN69479
            }
        }
    }
}


