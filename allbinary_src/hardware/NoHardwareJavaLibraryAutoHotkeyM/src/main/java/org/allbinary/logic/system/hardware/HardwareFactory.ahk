; Generated Code Do Not Modify
; package org.allbinary.logic.system.hardware

class HardwareFactory extends JObject {
    f_SINGLETON := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "HardwareFactory")
            return
        HardwareFactory.f_instance := HardwareFactory().jinit_HardwareFactory_0()
    }

    initFields_HardwareFactory() {
        this.f_SINGLETON := NoHardware.getInstance_0()
    }
    static getInstance_0() {
        return HardwareFactory.f_instance
    }
    jinit_HardwareFactory_0() {
        this.jinit_JObject_0()
        this.initFields_HardwareFactory()
        return this
    }
    getInstance_1(l_os) {
        try {
            return this.f_SINGLETON
        } catch Any as jcaughtN66935e {
            jcaughtN66935 := JR.caught(jcaughtN66935e)
            if (JR.instanceOf(jcaughtN66935, "Exception")) {
                l_e := jcaughtN66935
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN66935
            }
        }
    }
}


