; Generated Code Do Not Modify
; package admin.taghelpers

class BasketRequestHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_BasketRequestHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_BasketRequestHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_BasketRequestHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return BasketRequestHelper().jinit_BasketRequestHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN69447e {
            jcaughtN69447 := JR.caught(jcaughtN69447e)
            if (JR.instanceOf(jcaughtN69447, "Exception")) {
                l_e := jcaughtN69447
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN69447
            }
        }
    }
}


