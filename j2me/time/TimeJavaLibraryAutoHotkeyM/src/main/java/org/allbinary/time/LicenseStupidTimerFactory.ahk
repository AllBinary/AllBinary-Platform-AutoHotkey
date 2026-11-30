; Generated Code Do Not Modify
; package org.allbinary.time

class LicenseStupidTimerFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LicenseStupidTimerFactory")
            return
        LicenseStupidTimerFactory.f_instance := StupidTimer().jinit_StupidTimer_0()
    }

    initFields_LicenseStupidTimerFactory() {
    }

    jinit_LicenseStupidTimerFactory_0() {
        this.jinit_JObject_0()
        this.initFields_LicenseStupidTimerFactory()
        return this
    }
    static getInstance_0() {
        return LicenseStupidTimerFactory.f_instance
    }
}


