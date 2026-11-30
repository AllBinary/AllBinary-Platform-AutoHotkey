; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class AbeClientInformation extends ClientInformation {
    f_logUtil := JNull

    initFields_AbeClientInformation() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_AbeClientInformation_4(l_name, l_version, l_specialName, l_shortName) {
        this.jinit_ClientInformation_4(l_name, l_version, l_specialName, l_shortName)
        this.initFields_AbeClientInformation()
        return this
    }
    init_0() {
        try {
            this.setOperatingSystemInterface_1(OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0())
            l_licenseInitInfo := LicenseInitInfoUtil.getInstance_0().read_0()
            this.setLicenseId_1(l_licenseInitInfo.getLicenseId_0())
            this.setLicenseServers_1(l_licenseInitInfo.getServerList_0())
            l_stringValidationUtil := StringValidationUtil.getInstance_0()
            if (l_stringValidationUtil.isEmpty_1(this.getLicenseId_0())) {
                l_NONE := "No License Id"
                this.setLicenseId_1(l_NONE)
            }
            l_commonStrings := CommonStrings.getInstance_0()
            PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1("Special Name: ").append_1(this.getSpecialName_0()).toString_0(), this, l_commonStrings.f_CONSTRUCTOR)
        } catch Any as jcaughtN69040e {
            jcaughtN69040 := JR.caught(jcaughtN69040e)
            if (JR.instanceOf(jcaughtN69040, "Exception")) {
                l_e := jcaughtN69040
            l_logUtil := LogUtil.getInstance_0()
            l_commonStrings := CommonStrings.getInstance_0()
            l_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_CONSTRUCTOR, l_e)
            } else {
                throw jcaughtN69040
            }
        }
    }
}


