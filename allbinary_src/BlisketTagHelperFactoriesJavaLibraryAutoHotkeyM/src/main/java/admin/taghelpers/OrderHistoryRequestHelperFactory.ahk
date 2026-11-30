; Generated Code Do Not Modify
; package admin.taghelpers

class OrderHistoryRequestHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_OrderHistoryRequestHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_OrderHistoryRequestHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_OrderHistoryRequestHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return OrderHistoryRequestHelper().jinit_OrderHistoryRequestHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN68485e {
            jcaughtN68485 := JR.caught(jcaughtN68485e)
            if (JR.instanceOf(jcaughtN68485, "Exception")) {
                l_e := jcaughtN68485
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68485
            }
        }
    }
}


