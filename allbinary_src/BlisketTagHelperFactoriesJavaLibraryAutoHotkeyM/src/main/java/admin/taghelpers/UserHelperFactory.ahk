; Generated Code Do Not Modify
; package admin.taghelpers

class UserHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_UserHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_UserHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_UserHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return UserHelper().jinit_UserHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN85222e {
            jcaughtN85222 := JR.caught(jcaughtN85222e)
            if (JR.instanceOf(jcaughtN85222, "Exception")) {
                l_e := jcaughtN85222
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN85222
            }
        }
    }
}


