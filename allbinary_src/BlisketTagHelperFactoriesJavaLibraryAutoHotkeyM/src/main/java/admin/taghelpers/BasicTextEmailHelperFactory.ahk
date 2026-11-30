; Generated Code Do Not Modify
; package admin.taghelpers

class BasicTextEmailHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_BasicTextEmailHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_BasicTextEmailHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_BasicTextEmailHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return BasicTextEmailHelper().jinit_BasicTextEmailHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN68458e {
            jcaughtN68458 := JR.caught(jcaughtN68458e)
            if (JR.instanceOf(jcaughtN68458, "Exception")) {
                l_e := jcaughtN68458
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68458
            }
        }
    }
}


