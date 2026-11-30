; Generated Code Do Not Modify
; package admin.taghelpers

class QuoteHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_QuoteHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_QuoteHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_QuoteHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return QuoteHelper().jinit_QuoteHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN69312e {
            jcaughtN69312 := JR.caught(jcaughtN69312e)
            if (JR.instanceOf(jcaughtN69312, "Exception")) {
                l_e := jcaughtN69312
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN69312
            }
        }
    }
}


