; Generated Code Do Not Modify
; package org.allbinary.globals

class FREEBLISKET_PATH_GLOBALS extends JObject {
    f_INSTALLPATH := JNull
    f_XSLPATH := JNull
    f_TEMPLATEPATH := JNull
    f_STYLEPATH := JNull
    f_THEMEPATH := JNull
    f_DBINITPATH := JNull
    f_LINEDATAPATH := JNull
    f_CONFIGURATIONPATH := JNull
    f_USERCONFIGURATIONPATH := JNull
    f_CONTEXTCONFIGURATIONPATH := JNull
    f_LICENSEERRORPAGE := JNull
    f_ERRORPAGE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "FREEBLISKET_PATH_GLOBALS")
            return
        FREEBLISKET_PATH_GLOBALS.f_instance := FREEBLISKET_PATH_GLOBALS().jinit_FREEBLISKET_PATH_GLOBALS_0()
    }

    initFields_FREEBLISKET_PATH_GLOBALS() {
        this.f_TEMPLATEPATH := ("template" . AbPathData.getInstance_0().f_SEPARATOR)
        this.f_STYLEPATH := ((this.f_TEMPLATEPATH . "style") . AbPathData.getInstance_0().f_SEPARATOR)
        this.f_THEMEPATH := ((this.f_STYLEPATH . "theme") . AbPathData.getInstance_0().f_SEPARATOR)
        this.f_DBINITPATH := ((PATH_GLOBALS.getInstance_0().f_INIT_PATH . "db") . AbPathData.getInstance_0().f_SEPARATOR)
        this.f_LINEDATAPATH := ((PATH_GLOBALS.getInstance_0().f_INIT_PATH . "lineData") . AbPathData.getInstance_0().f_SEPARATOR)
        this.f_LICENSEERRORPAGE := "LicensingError.jsp"
        this.f_ERRORPAGE := "Error.jsp"
    }
    static getInstance_0() {
        return FREEBLISKET_PATH_GLOBALS.f_instance
    }
    jinit_FREEBLISKET_PATH_GLOBALS_0() {
        this.jinit_JObject_0()
        this.initFields_FREEBLISKET_PATH_GLOBALS()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("install")
        l_stringBuffer.append_1(AbPathData.getInstance_0().f_SEPARATOR)
        this.f_INSTALLPATH := l_stringBuffer.toString_0()
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_stringBuffer.append_1(PATH_GLOBALS.getInstance_0().f_INIT_PATH)
        l_stringBuffer.append_1("views")
        l_stringBuffer.append_1(AbPathData.getInstance_0().f_SEPARATOR)
        this.f_XSLPATH := l_stringBuffer.toString_0()
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_stringBuffer.append_1(this.f_XSLPATH)
        l_stringBuffer.append_1("configuration")
        l_stringBuffer.append_1(AbPathData.getInstance_0().f_SEPARATOR)
        this.f_CONFIGURATIONPATH := l_stringBuffer.toString_0()
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_stringBuffer.append_1(this.f_CONFIGURATIONPATH)
        l_stringBuffer.append_1("user")
        l_stringBuffer.append_1(AbPathData.getInstance_0().f_SEPARATOR)
        this.f_USERCONFIGURATIONPATH := l_stringBuffer.toString_0()
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_stringBuffer.append_1(this.f_CONFIGURATIONPATH)
        l_stringBuffer.append_1("context")
        l_stringBuffer.append_1(AbPathData.getInstance_0().f_SEPARATOR)
        this.f_CONTEXTCONFIGURATIONPATH := l_stringBuffer.toString_0()
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        return this
    }
}


