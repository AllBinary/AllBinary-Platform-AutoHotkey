; Generated Code Do Not Modify
; package org.allbinary.logic.io.path

class AbPathUtil extends JObject {
    f_NO_ABPATH := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AbPathUtil")
            return
        AbPathUtil.f_instance := AbPathUtil().jinit_AbPathUtil_0()
    }

    initFields_AbPathUtil() {
        this.f_NO_ABPATH := AbPath.createAbPath_0()
    }

    jinit_AbPathUtil_0() {
        this.jinit_JObject_0()
        this.initFields_AbPathUtil()
        return this
    }
    static getInstance_0() {
        return AbPathUtil.f_instance
    }
}


