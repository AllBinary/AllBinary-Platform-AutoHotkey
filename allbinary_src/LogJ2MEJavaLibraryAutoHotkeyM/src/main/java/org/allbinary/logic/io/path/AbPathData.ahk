; Generated Code Do Not Modify
; package org.allbinary.logic.io.path

class AbPathData extends JObject {
    f_EXTENSION_SEP := JNull
    f_SEPARATORCHAR := 0
    f_SEPARATOR := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AbPathData")
            return
        AbPathData.f_instance := AbPathData().jinit_AbPathData_0()
    }

    initFields_AbPathData() {
        this.f_EXTENSION_SEP := CommonSeps.getInstance_0().f_PERIOD
        this.f_SEPARATORCHAR := 47
        this.f_SEPARATOR := CommonSeps.getInstance_0().f_FORWARD_SLASH
    }
    static getInstance_0() {
        return AbPathData.f_instance
    }
    jinit_AbPathData_0() {
        this.jinit_JObject_0()
        this.initFields_AbPathData()
        return this
    }
}


