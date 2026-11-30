; Generated Code Do Not Modify
; package org.allbinary.globals

class Globals extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "Globals")
            return
        Globals.f_instance := Globals().jinit_Globals_0()
    }

    initFields_Globals() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return Globals.f_instance
    }
    jinit_Globals_0() {
        this.jinit_JObject_0()
        this.initFields_Globals()
        return this
    }
    init_2(l_classLoader, l_pathString) {
        l_commonStrings := CommonStrings.getInstance_0()
        l_appUrlGlobals := AppUrlGlobals().jinit_AppUrlGlobals_0()
        l_appUrlGlobals.setWebappPath_1(l_pathString)
        URLGLOBALS.init_1(l_appUrlGlobals)
        WebappClassLoaderInfo.setLoader_1(l_classLoader)
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("Setting Up AllBinary System Configuration Args: ")
        l_stringBuffer.append_1(l_pathString)
        l_stringBuffer.append_1(" ClassLoader: ")
        l_stringBuffer.append_1(JR.getClass(l_classLoader).getName_0())
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, l_commonStrings.f_INIT)
        l_stringValidationUtil := StringValidationUtil.getInstance_0()
        if (l_stringValidationUtil.isEmpty_1(l_pathString)) {
            l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
            l_stringBuffer.append_1("No Path Provided. Using Process Path: ")
            l_stringBuffer.append_1(l_pathString)
            l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
            l_stringBuffer.append_1(CommonSeps.getInstance_0().f_EQUALS)
            l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
            l_stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, l_commonStrings.f_INIT)
        }
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_stringBuffer.append_1("Webapp Path Set To: ")
        l_stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, l_commonStrings.f_INIT)
    }
}


