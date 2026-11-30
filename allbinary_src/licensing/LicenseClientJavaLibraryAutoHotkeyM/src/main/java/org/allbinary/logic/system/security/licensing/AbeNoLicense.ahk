; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class AbeNoLicense extends JObject {
    static jinterfaces := " AbeLicenseInterface "
    f_serverVector := JNull
    static f_abeNoLicense := JNull

    static __New() {
        if (this.Prototype.__Class != "AbeNoLicense")
            return
        AbeNoLicense.f_abeNoLicense := AbeNoLicense().jinit_AbeNoLicense_0()
    }

    initFields_AbeNoLicense() {
        this.f_serverVector := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_AbeNoLicense_0() {
        this.jinit_JObject_0()
        this.initFields_AbeNoLicense()
        return this
    }
    static getInstance_0() {
        return AbeNoLicense.f_abeNoLicense
    }
    hasKey_0() {
        return false
    }
    getKey_1(l_keyName) {
        return StringUtil.getInstance_0().f_EMPTY_STRING
    }
    getLicenseId_0() {
        return StringUtil.getInstance_0().f_EMPTY_STRING
    }
    getSpecial_0() {
        return StringUtil.getInstance_0().f_EMPTY_STRING
    }
    getServers_0() {
        return this.f_serverVector
    }
    isValid_0() {
        return false
    }
    getLicenseType_0() {
        return LicenseTypeFactory.getInstance_0().f_UNKNOWN
    }
}


