; Generated Code Do Not Modify
; package admin.taghelpers

class BasicGroupItemsRequestHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_BasicGroupItemsRequestHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_BasicGroupItemsRequestHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_BasicGroupItemsRequestHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return BasicGroupItemsRequestHelper().jinit_BasicGroupItemsRequestHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN68776e {
            jcaughtN68776 := JR.caught(jcaughtN68776e)
            if (JR.instanceOf(jcaughtN68776, "Exception")) {
                l_e := jcaughtN68776
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68776
            }
        }
    }
}


