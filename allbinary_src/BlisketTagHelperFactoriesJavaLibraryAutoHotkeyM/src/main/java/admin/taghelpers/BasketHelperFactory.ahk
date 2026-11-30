; Generated Code Do Not Modify
; package admin.taghelpers

class BasketHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_BasketHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_BasketHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_BasketHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return BasketHelper().jinit_BasketHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN69245e {
            jcaughtN69245 := JR.caught(jcaughtN69245e)
            if (JR.instanceOf(jcaughtN69245, "Exception")) {
                l_e := jcaughtN69245
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN69245
            }
        }
    }
}


