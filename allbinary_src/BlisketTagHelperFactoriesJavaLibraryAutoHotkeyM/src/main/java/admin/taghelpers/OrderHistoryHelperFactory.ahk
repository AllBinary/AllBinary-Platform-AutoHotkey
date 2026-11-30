; Generated Code Do Not Modify
; package admin.taghelpers

class OrderHistoryHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_OrderHistoryHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_OrderHistoryHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_OrderHistoryHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return OrderHistoryHelper().jinit_OrderHistoryHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN69488e {
            jcaughtN69488 := JR.caught(jcaughtN69488e)
            if (JR.instanceOf(jcaughtN69488, "Exception")) {
                l_e := jcaughtN69488
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN69488
            }
        }
    }
}


