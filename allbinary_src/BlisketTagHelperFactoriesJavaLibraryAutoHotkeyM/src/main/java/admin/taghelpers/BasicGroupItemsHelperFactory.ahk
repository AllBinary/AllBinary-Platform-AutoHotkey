; Generated Code Do Not Modify
; package admin.taghelpers

class BasicGroupItemsHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_BasicGroupItemsHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_BasicGroupItemsHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_BasicGroupItemsHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return BasicGroupItemsHelper().jinit_BasicGroupItemsHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN68552e {
            jcaughtN68552 := JR.caught(jcaughtN68552e)
            if (JR.instanceOf(jcaughtN68552, "Exception")) {
                l_e := jcaughtN68552
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68552
            }
        }
    }
}


