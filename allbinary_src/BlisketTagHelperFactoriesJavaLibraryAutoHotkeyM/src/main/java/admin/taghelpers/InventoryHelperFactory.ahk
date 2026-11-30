; Generated Code Do Not Modify
; package admin.taghelpers

class InventoryHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_InventoryHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_InventoryHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_InventoryHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return InventoryHelper().jinit_InventoryHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN69391e {
            jcaughtN69391 := JR.caught(jcaughtN69391e)
            if (JR.instanceOf(jcaughtN69391, "Exception")) {
                l_e := jcaughtN69391
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN69391
            }
        }
    }
}


