; Generated Code Do Not Modify
; package admin.taghelpers

class AuthenticationHelperFactory extends JObject {
    static jinterfaces := " TagHelperFactoryInterface "
    static f_CLASSNAME := "admin.taghelpers.AuthenticationHelper"
    static f_FACTORYNAME := "AuthenticationHelperFactory"

    initFields_AuthenticationHelperFactory() {
    }
    jinit_AuthenticationHelperFactory_0() {
        this.jinit_JObject_0()
        this.initFields_AuthenticationHelperFactory()
        return this
    }
    getInstance_2_HashMap_PageContext(l_hashMap, l_pageContext) {
        return HelperFactory.getInstance_4(AuthenticationHelperFactory.f_FACTORYNAME, AuthenticationHelperFactory.f_CLASSNAME, l_hashMap, l_pageContext)
    }
    getInstance_2_HashMap_HttpServletRequest(l_hashMap, l_httpServletRequest) {
        return HelperFactory.getInstance_4(AuthenticationHelperFactory.f_FACTORYNAME, AuthenticationHelperFactory.f_CLASSNAME, l_hashMap, l_httpServletRequest)
    }
    getInstance_2(a1, a2) {
        if (JR.isA(a1, "HashMap") && JR.isA(a2, "PageContext"))
            return this.getInstance_2_HashMap_PageContext(a1, a2)
        if (JR.isA(a1, "HashMap") && JR.isA(a2, "HttpServletRequest"))
            return this.getInstance_2_HashMap_HttpServletRequest(a1, a2)
        return this.getInstance_2_HashMap_PageContext(a1, a2)
    }
}


