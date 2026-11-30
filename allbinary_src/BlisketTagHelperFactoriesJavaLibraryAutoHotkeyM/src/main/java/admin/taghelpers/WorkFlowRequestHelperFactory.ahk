; Generated Code Do Not Modify
; package admin.taghelpers

class WorkFlowRequestHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_WorkFlowRequestHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_WorkFlowRequestHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_WorkFlowRequestHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return WorkFlowHelper().jinit_WorkFlowHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN68562e {
            jcaughtN68562 := JR.caught(jcaughtN68562e)
            if (JR.instanceOf(jcaughtN68562, "Exception")) {
                l_e := jcaughtN68562
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68562
            }
        }
    }
}


