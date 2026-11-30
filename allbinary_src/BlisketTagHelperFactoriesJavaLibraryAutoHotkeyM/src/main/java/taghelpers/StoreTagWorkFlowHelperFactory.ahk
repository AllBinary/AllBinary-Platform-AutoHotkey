; Generated Code Do Not Modify
; package taghelpers

class StoreTagWorkFlowHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_StoreTagWorkFlowHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_StoreTagWorkFlowHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_StoreTagWorkFlowHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return StoreTagWorkFlowHelper().jinit_StoreTagWorkFlowHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN68636e {
            jcaughtN68636 := JR.caught(jcaughtN68636e)
            if (JR.instanceOf(jcaughtN68636, "Exception")) {
                l_e := jcaughtN68636
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68636
            }
        }
    }
}


