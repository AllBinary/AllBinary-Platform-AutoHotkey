; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class LicenseType extends JObject {
    f_name := JNull

    initFields_LicenseType() {
    }
    jinit_LicenseType_1(l_name) {
        this.jinit_JObject_0()
        this.initFields_LicenseType()
        this.setName_1(l_name)
        return this
    }
    setName_1(l_name) {
        this.f_name := l_name
    }
    getName_0() {
        return this.f_name
    }
}


