; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class LicenseInterfaceSingleton extends JObject {
    static f_licenseInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "LicenseInterfaceSingleton")
            return
        LicenseInterfaceSingleton.f_licenseInterface := AbeNoLicense.getInstance_0()
    }

    initFields_LicenseInterfaceSingleton() {
    }

    jinit_LicenseInterfaceSingleton_0() {
        this.jinit_JObject_0()
        this.initFields_LicenseInterfaceSingleton()
        return this
    }
    static getInstance_0() {
        return LicenseInterfaceSingleton.f_licenseInterface
    }
    static init_1(l_licenseInterface) {
        if ((l_licenseInterface != JNull)) {
            LicenseInterfaceSingleton.f_licenseInterface := l_licenseInterface
        }
    }
}


