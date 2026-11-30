; Generated Code Do Not Modify
; package admin.taghelpers

class AuthenticationHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_AuthenticationHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_AuthenticationHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_AuthenticationHelperFactory()
        return this
    }
    getInstance_2_HashMap_PageContext(l_hashMap, l_pageContext) {
        try {
            return AuthenticationHelper().jinit_AuthenticationHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN69132e {
            jcaughtN69132 := JR.caught(jcaughtN69132e)
            if (JR.instanceOf(jcaughtN69132, "Exception")) {
                l_e := jcaughtN69132
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN69132
            }
        }
    }
    getInstance_2_HashMap_HttpServletRequest(l_hashMap, l_httpServletRequest) {
        try {
            return AuthenticationHelper().jinit_AuthenticationHelper_2(l_hashMap, l_httpServletRequest)
        } catch Any as jcaughtN69432e {
            jcaughtN69432 := JR.caught(jcaughtN69432e)
            if (JR.instanceOf(jcaughtN69432, "Exception")) {
                l_e := jcaughtN69432
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN69432
            }
        }
    }
    getInstance_2(a1, a2) {
        if (JR.isA(a1, "HashMap") && JR.isA(a2, "PageContext"))
            return this.getInstance_2_HashMap_PageContext(a1, a2)
        if (JR.isA(a1, "HashMap") && JR.isA(a2, "HttpServletRequest"))
            return this.getInstance_2_HashMap_HttpServletRequest(a1, a2)
        return this.getInstance_2_HashMap_PageContext(a1, a2)
    }
}


