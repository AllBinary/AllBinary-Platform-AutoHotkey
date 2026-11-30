; Generated Code Do Not Modify
; package org.allbinary.globals

class WebAppUrlGlobals extends UrlGlobalsInterface {
    f_path := JNull
    f_isWebappPathSet := false

    initFields_WebAppUrlGlobals() {
        this.f_isWebappPathSet := false
    }

    jinit_WebAppUrlGlobals_0() {
        this.jinit_UrlGlobalsInterface_0()
        this.initFields_WebAppUrlGlobals()
        return this
    }
    isTestingMode_0() {
        return InitInfo.getInstance_0().isTesting_0()
    }
    getWebappPath_0() {
        return this.f_path
    }
    setWebappPath_1(l_path) {
        l_path := l_path
        this.f_isWebappPathSet := true
    }
    getTestHtmlPath_0() {
        return InitInfo.getInstance_0().getTestHtmlPath_0()
    }
    getMainPath_0() {
        l_mainPath := InitInfo.getInstance_0().getMainPath_0()
        if ((!StringValidationUtil.getInstance_0().isEmpty_1(l_mainPath))) {
            return l_mainPath
        } else if (this.f_isWebappPathSet) {
            return this.getWebappPath_0()
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Webapp Path is not set"))
        }
    }
}


