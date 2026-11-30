; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class LicenseTypeFactory extends JObject {
    f_UNKNOWN := JNull
    f_DEMO := JNull
    f_NORMAL := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LicenseTypeFactory")
            return
        LicenseTypeFactory.f_instance := LicenseTypeFactory().jinit_LicenseTypeFactory_0()
    }

    initFields_LicenseTypeFactory() {
        this.f_UNKNOWN := LicenseType().jinit_LicenseType_1(CommonStrings.getInstance_0().f_UNKNOWN)
        this.f_DEMO := LicenseType().jinit_LicenseType_1("Demo")
        this.f_NORMAL := LicenseType().jinit_LicenseType_1("Normal")
    }

    jinit_LicenseTypeFactory_0() {
        this.jinit_JObject_0()
        this.initFields_LicenseTypeFactory()
        return this
    }
    static getInstance_0() {
        return LicenseTypeFactory.f_instance
    }
    getInstance_1(l_name) {
        if ((this.f_DEMO.getName_0().compareTo_1(l_name) == 0)) {
            return this.f_DEMO
        } else if ((this.f_NORMAL.getName_0().compareTo_1(l_name) == 0)) {
            return this.f_NORMAL
        }
        return this.f_UNKNOWN
    }
}


