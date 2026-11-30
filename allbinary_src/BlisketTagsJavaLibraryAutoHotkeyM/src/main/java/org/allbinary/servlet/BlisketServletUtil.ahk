; Generated Code Do Not Modify
; package org.allbinary.servlet

class BlisketServletUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BlisketServletUtil")
            return
        BlisketServletUtil.f_instance := BlisketServletUtil().jinit_BlisketServletUtil_0()
    }

    initFields_BlisketServletUtil() {
    }

    jinit_BlisketServletUtil_0() {
        this.jinit_JObject_0()
        this.initFields_BlisketServletUtil()
        return this
    }
    static getInstance_0() {
        return BlisketServletUtil.f_instance
    }
    init_1(l_request) {
        l_urlGlobals := AppUrlGlobals().jinit_AppUrlGlobals_0()
        l_urlGlobals.setWebappPath_1(l_request.getServletContext_0().getRealPath_1(AbPathData.getInstance_0().f_SEPARATOR))
        URLGLOBALS.init_1(l_urlGlobals)
        WebappClassLoaderInfo.setLoader_1(JR.getClass(this).getClassLoader_0())
    }
}


