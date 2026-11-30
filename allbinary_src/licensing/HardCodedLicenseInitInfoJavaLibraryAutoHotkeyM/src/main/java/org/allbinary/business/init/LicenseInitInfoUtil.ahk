; Generated Code Do Not Modify
; package org.allbinary.business.init

class LicenseInitInfoUtil extends JObject {
    f_INITFILENAME := JNull
    f_ABOUT := JNull
    f_PRIVACY_POLICY := JNull
    f_OFFICIAL_ALLBINARY_SERVICES_SERVER := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LicenseInitInfoUtil")
            return
        LicenseInitInfoUtil.f_instance := LicenseInitInfoUtil().jinit_LicenseInitInfoUtil_0()
    }

    initFields_LicenseInitInfoUtil() {
        this.f_INITFILENAME := "licenseinitdata.dat"
        this.f_ABOUT := "about"
        this.f_PRIVACY_POLICY := "privacy_policy"
        this.f_OFFICIAL_ALLBINARY_SERVICES_SERVER := "https://services.allbinary.com/LicServ/serverssl.php"
    }
    static getInstance_0() {
        return LicenseInitInfoUtil.f_instance
    }
    setFilePath_1(l_filePath) {
    }
    jinit_LicenseInitInfoUtil_0() {
        this.jinit_JObject_0()
        this.initFields_LicenseInitInfoUtil()
        return this
    }
    write_1(l_initData) {
    }
    read_0() {
        return this.readAgain_1(0)
    }
    readAgain_1(l_initializeCounter) {
        l_licenseInitInfo := LicenseInitInfo().jinit_LicenseInitInfo_0()
        l_licenseInitInfo.clearServers_0()
        l_licenseInitInfo.addServer_1(this.f_OFFICIAL_ALLBINARY_SERVICES_SERVER)
        return l_licenseInitInfo
    }
}


