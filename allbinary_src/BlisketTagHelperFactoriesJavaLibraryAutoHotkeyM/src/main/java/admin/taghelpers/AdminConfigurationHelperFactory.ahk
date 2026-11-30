; Generated Code Do Not Modify
; package admin.taghelpers

class AdminConfigurationHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_AdminConfigurationHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_AdminConfigurationHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_AdminConfigurationHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return AdminConfigurationHelper().jinit_AdminConfigurationHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN68514e {
            jcaughtN68514 := JR.caught(jcaughtN68514e)
            if (JR.instanceOf(jcaughtN68514, "Exception")) {
                l_e := jcaughtN68514
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68514
            }
        }
    }
}


