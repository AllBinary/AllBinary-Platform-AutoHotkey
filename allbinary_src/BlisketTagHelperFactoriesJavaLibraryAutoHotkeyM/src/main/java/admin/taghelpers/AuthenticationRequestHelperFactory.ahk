; Generated Code Do Not Modify
; package admin.taghelpers

class AuthenticationRequestHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_AuthenticationRequestHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_AuthenticationRequestHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_AuthenticationRequestHelperFactory()
        return this
    }
    getInstance_2_HashMap_PageContext(l_hashMap, l_pageContext) {
        try {
            return AuthenticationRequestHelper().jinit_AuthenticationRequestHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN68875e {
            jcaughtN68875 := JR.caught(jcaughtN68875e)
            if (JR.instanceOf(jcaughtN68875, "Exception")) {
                l_e := jcaughtN68875
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68875
            }
        }
    }
    getInstance_2_HashMap_HttpServletRequest(l_hashMap, l_httpServletRequest) {
        try {
            return AuthenticationRequestHelper().jinit_AuthenticationRequestHelper_2(l_hashMap, l_httpServletRequest)
        } catch Any as jcaughtN69175e {
            jcaughtN69175 := JR.caught(jcaughtN69175e)
            if (JR.instanceOf(jcaughtN69175, "Exception")) {
                l_e := jcaughtN69175
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN69175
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


