; Generated Code Do Not Modify
; package taghelpers

class OrderHistoryHelperFactory extends JObject {
    f_logUtil := JNull

    initFields_OrderHistoryHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_OrderHistoryHelperFactory_0() {
        this.jinit_JObject_0()
        this.initFields_OrderHistoryHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return OrderHistoryHelper().jinit_OrderHistoryHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN69548e {
            jcaughtN69548 := JR.caught(jcaughtN69548e)
            if (JR.instanceOf(jcaughtN69548, "Exception")) {
                l_e := jcaughtN69548
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN69548
            }
        }
    }
}


