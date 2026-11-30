; Generated Code Do Not Modify
; package org.allbinary.globals

class AppUrlGlobals extends UrlGlobalsInterface {
    f_path := JNull
    static f_NULL_APP_URL_GLOBALS := JNull

    static __New() {
        if (this.Prototype.__Class != "AppUrlGlobals")
            return
        AppUrlGlobals.f_NULL_APP_URL_GLOBALS := AppUrlGlobals().jinit_AppUrlGlobals_0()
    }

    initFields_AppUrlGlobals() {
        this.f_path := StringUtil.getInstance_0().f_EMPTY_STRING
    }

    jinit_AppUrlGlobals_0() {
        this.jinit_UrlGlobalsInterface_0()
        this.initFields_AppUrlGlobals()
        return this
    }
    isTestingMode_0() {
        return false
    }
    getWebappPath_0() {
        return this.f_path
    }
    setWebappPath_1(l_path) {
        this.f_path := l_path
        if ((!((this.f_path.endsWith_1("\") || this.f_path.endsWith_1("/"))))) {
            this.f_path := (this.f_path . "\")
        }
    }
    getTestHtmlPath_0() {
        return StringUtil.getInstance_0().f_EMPTY_STRING
    }
    getMainPath_0() {
        return this.f_path
    }
}


