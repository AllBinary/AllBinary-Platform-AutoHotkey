; Generated Code Do Not Modify
; package org.allbinary.logic.system.os

class SystemProperties extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "SystemProperties")
            return
        SystemProperties.f_instance := SystemProperties().jinit_SystemProperties_0()
    }

    initFields_SystemProperties() {
    }
    static getInstance_0() {
        return SystemProperties.f_instance
    }
    jinit_SystemProperties_0() {
        this.jinit_JObject_0()
        this.initFields_SystemProperties()
        return this
    }
    getName_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getArch_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getVersion_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getUserHomePath_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
}


