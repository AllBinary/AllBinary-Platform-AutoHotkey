; Generated Code Do Not Modify
; package org.allbinary

class AppletUtil extends JObject {
    static f_applet := false

    initFields_AppletUtil() {
    }
    jinit_AppletUtil_0() {
        this.jinit_JObject_0()
        this.initFields_AppletUtil()
        return this
    }
    static setApplet_0() {
        AppletUtil.f_applet := true
    }
    static isAppletLoader_1(l_anyType) {
        return AppletUtil.f_applet
    }
}


