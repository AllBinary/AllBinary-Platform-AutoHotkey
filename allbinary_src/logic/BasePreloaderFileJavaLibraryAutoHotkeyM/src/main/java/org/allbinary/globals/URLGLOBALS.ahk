; Generated Code Do Not Modify
; package org.allbinary.globals

class URLGLOBALS extends JObject {
    static f_urlGlobalsInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "URLGLOBALS")
            return
        URLGLOBALS.f_urlGlobalsInterface := AppUrlGlobals.f_NULL_APP_URL_GLOBALS
    }

    initFields_URLGLOBALS() {
    }

    jinit_URLGLOBALS_0() {
        this.jinit_JObject_0()
        this.initFields_URLGLOBALS()
        return this
    }
    static init_1(l_urlGlobalsInterface) {
        URLGLOBALS.f_urlGlobalsInterface := l_urlGlobalsInterface
    }
    static isTestingMode_0() {
        return URLGLOBALS.f_urlGlobalsInterface.isTestingMode_0()
    }
    static getWebappPath_0() {
        return URLGLOBALS.f_urlGlobalsInterface.getWebappPath_0()
    }
    static getTestHtmlPath_0() {
        return URLGLOBALS.f_urlGlobalsInterface.getTestHtmlPath_0()
    }
    static getMainPath_0() {
        return URLGLOBALS.f_urlGlobalsInterface.getMainPath_0()
    }
}


