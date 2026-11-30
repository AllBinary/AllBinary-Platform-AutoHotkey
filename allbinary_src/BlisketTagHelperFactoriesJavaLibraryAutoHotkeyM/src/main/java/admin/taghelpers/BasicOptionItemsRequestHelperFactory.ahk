; Generated Code Do Not Modify
; package admin.taghelpers

class BasicOptionItemsRequestHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_BasicOptionItemsRequestHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_BasicOptionItemsRequestHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_BasicOptionItemsRequestHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return BasicOptionItemsRequestHelper().jinit_BasicOptionItemsRequestHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN68751e {
            jcaughtN68751 := JR.caught(jcaughtN68751e)
            if (JR.instanceOf(jcaughtN68751, "Exception")) {
                l_e := jcaughtN68751
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68751
            }
        }
    }
}


