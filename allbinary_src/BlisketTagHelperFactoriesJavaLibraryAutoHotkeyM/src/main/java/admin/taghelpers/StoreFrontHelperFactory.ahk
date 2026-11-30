; Generated Code Do Not Modify
; package admin.taghelpers

class StoreFrontHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_StoreFrontHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_StoreFrontHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_StoreFrontHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return StoreFrontHelper().jinit_StoreFrontHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN68876e {
            jcaughtN68876 := JR.caught(jcaughtN68876e)
            if (JR.instanceOf(jcaughtN68876, "Exception")) {
                l_e := jcaughtN68876
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68876
            }
        }
    }
}


