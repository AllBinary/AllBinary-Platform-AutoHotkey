; Generated Code Do Not Modify
; package admin.taghelpers

class AdminConfigurationRequestHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_AdminConfigurationRequestHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_AdminConfigurationRequestHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_AdminConfigurationRequestHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return AdminConfigurationRequestHelper().jinit_AdminConfigurationRequestHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN68530e {
            jcaughtN68530 := JR.caught(jcaughtN68530e)
            if (JR.instanceOf(jcaughtN68530, "Exception")) {
                l_e := jcaughtN68530
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68530
            }
        }
    }
}


