; Generated Code Do Not Modify
; package admin.taghelpers

class StoreFrontsRequestHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_StoreFrontsRequestHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_StoreFrontsRequestHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_StoreFrontsRequestHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return StoreFrontsRequestHelper().jinit_StoreFrontsRequestHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN69338e {
            jcaughtN69338 := JR.caught(jcaughtN69338e)
            if (JR.instanceOf(jcaughtN69338, "Exception")) {
                l_e := jcaughtN69338
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN69338
            }
        }
    }
}


