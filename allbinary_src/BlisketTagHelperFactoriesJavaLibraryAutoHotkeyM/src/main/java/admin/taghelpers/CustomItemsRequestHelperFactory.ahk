; Generated Code Do Not Modify
; package admin.taghelpers

class CustomItemsRequestHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_CustomItemsRequestHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_CustomItemsRequestHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_CustomItemsRequestHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return CustomItemsRequestHelper().jinit_CustomItemsRequestHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN68736e {
            jcaughtN68736 := JR.caught(jcaughtN68736e)
            if (JR.instanceOf(jcaughtN68736, "Exception")) {
                l_e := jcaughtN68736
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68736
            }
        }
    }
}


