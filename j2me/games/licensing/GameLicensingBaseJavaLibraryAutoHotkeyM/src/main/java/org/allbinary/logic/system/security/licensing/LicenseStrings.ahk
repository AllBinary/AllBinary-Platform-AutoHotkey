; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class LicenseStrings extends JObject {
    f_LOCKED := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LicenseStrings")
            return
        LicenseStrings.f_instance := LicenseStrings().jinit_LicenseStrings_0()
    }

    initFields_LicenseStrings() {
        this.f_LOCKED := "Demo Locked Feature"
    }

    jinit_LicenseStrings_0() {
        this.jinit_JObject_0()
        this.initFields_LicenseStrings()
        return this
    }
    static getInstance_0() {
        return LicenseStrings.f_instance
    }
}


