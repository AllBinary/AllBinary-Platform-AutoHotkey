; Generated Code Do Not Modify
; package taghelpers

class InventoryHelperFactory extends JObject {
    f_logUtil := JNull

    initFields_InventoryHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_InventoryHelperFactory_0() {
        this.jinit_JObject_0()
        this.initFields_InventoryHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return InventoryHelper().jinit_InventoryHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN69442e {
            jcaughtN69442 := JR.caught(jcaughtN69442e)
            if (JR.instanceOf(jcaughtN69442, "Exception")) {
                l_e := jcaughtN69442
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN69442
            }
        }
    }
}


