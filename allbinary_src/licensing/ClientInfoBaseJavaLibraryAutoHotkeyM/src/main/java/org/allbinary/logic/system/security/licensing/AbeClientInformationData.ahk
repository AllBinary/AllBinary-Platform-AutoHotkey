; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class AbeClientInformationData extends JObject {
    f_KEY := JNull
    f_NAME := JNull
    f_VERSION := JNull
    f_SPECIALNAME := JNull
    f_LICENSEID := JNull
    f_LICENSE_TYPE := JNull
    f_PREVIOUSLICENSEID := JNull
    f_OSNAME := JNull
    f_OSARCH := JNull
    f_OSVERSION := JNull
    f_OS := JNull
    f_HARDWARE := JNull
    f_LICENSESERVERS := JNull
    f_NEWLICENSE := JNull
    f_ISNEW := JNull
    f_SPECIAL := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AbeClientInformationData")
            return
        AbeClientInformationData.f_instance := AbeClientInformationData().jinit_AbeClientInformationData_0()
    }

    initFields_AbeClientInformationData() {
        this.f_KEY := "KEY"
        this.f_NAME := "NAME"
        this.f_VERSION := "VERSION"
        this.f_SPECIALNAME := "SPECIALNAME"
        this.f_LICENSEID := "LICENSEID"
        this.f_LICENSE_TYPE := "LICENSETYPE"
        this.f_PREVIOUSLICENSEID := "PREVIOUSLICENSEID"
        this.f_OSNAME := "OSNAME"
        this.f_OSARCH := "OSARCH"
        this.f_OSVERSION := "OSVERSION"
        this.f_OS := "OS"
        this.f_HARDWARE := "HARDWARE"
        this.f_LICENSESERVERS := "LICENSESERVERS"
        this.f_NEWLICENSE := "NEWLICENSE"
        this.f_ISNEW := "ISNEW"
        this.f_SPECIAL := "SPECIAL"
    }
    static getInstance_0() {
        return AbeClientInformationData.f_instance
    }
    jinit_AbeClientInformationData_0() {
        this.jinit_JObject_0()
        this.initFields_AbeClientInformationData()
        return this
    }
}


