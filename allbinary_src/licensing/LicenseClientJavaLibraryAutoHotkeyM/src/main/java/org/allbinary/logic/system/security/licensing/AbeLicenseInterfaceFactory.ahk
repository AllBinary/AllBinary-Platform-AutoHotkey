; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class AbeLicenseInterfaceFactory extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_time := 0
    f_check := false
    f_checkPeriod := 0
    f_abeLicenseInterface := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "AbeLicenseInterfaceFactory")
            return
        AbeLicenseInterfaceFactory.f_SINGLETON := AbeLicenseInterfaceFactory().jinit_AbeLicenseInterfaceFactory_0()
    }

    initFields_AbeLicenseInterfaceFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_time := 0
        this.f_check := false
        this.f_checkPeriod := 36000000
        this.f_abeLicenseInterface := JNull
    }
    static getInstance_0() {
        return AbeLicenseInterfaceFactory.f_SINGLETON
    }
    jinit_AbeLicenseInterfaceFactory_0() {
        this.jinit_JObject_0()
        this.initFields_AbeLicenseInterfaceFactory()
        return this
    }
    getLicenseInstance_1(l_abeClientInformation) {
        if (this.isTimeToGetKey_0()) {
            return this.get_1(l_abeClientInformation)
        } else {
            return this.f_abeLicenseInterface
        }
    }
    get_1(l_abeClientInformation) {
        try {
            this.f_logUtil.putF_3("Getting Keys", this, this.f_commonStrings.f_GET)
            this.f_abeLicenseInterface := AbeNoLicense.getInstance_0()
            l_licenseClient := AbeLicenseClient().jinit_AbeLicenseClient_0()
            this.f_abeLicenseInterface := l_licenseClient.get_1(l_abeClientInformation)
            if ((this.f_abeLicenseInterface != JNull)) {
                this.f_logUtil.putF_3(("Default Key: " . this.f_abeLicenseInterface.getKey_1(AbeClientInformationData.getInstance_0().f_KEY)), this, this.f_commonStrings.f_GET)
            }
            return this.f_abeLicenseInterface
        } catch Any as jcaughtN69325e {
            jcaughtN69325 := JR.caught(jcaughtN69325e)
            if (JR.instanceOf(jcaughtN69325, "IOException")) {
                l_e := jcaughtN69325
            this.f_logUtil.put_4("Licensing IO Error", this, this.f_commonStrings.f_GET, l_e)
            throw JR.throwable(LicensingException().jinit_LicensingException_1("License Server Connection Error"))
            } else if (JR.instanceOf(jcaughtN69325, "Exception")) {
                l_e := jcaughtN69325
            this.f_logUtil.put_4("Licensing Failure", this, this.f_commonStrings.f_GET, l_e)
            throw JR.throwable(LicensingException().jinit_LicensingException_1(("Unknown License Failure: " . JR.getClass(this).getName_0())))
            } else {
                throw jcaughtN69325
            }
        }
    }
    isTimeToGetKey_0() {
        l_calendar := Calendar.getInstance_0()
        l_currentTime := l_calendar.getTimeInMillis_0()
        if ((((((this.f_abeLicenseInterface == JNull) || (JR.eq(this.f_abeLicenseInterface, AbeNoLicense.getInstance_0()))) || (!this.f_abeLicenseInterface.hasKey_0())) || this.isCheck_0()) || ((l_currentTime - this.f_checkPeriod) > this.f_time))) {
            this.f_abeLicenseInterface := JNull
            this.f_time := l_currentTime
            return true
        } else {
            return false
        }
    }
    setCheck_1(l_check) {
        this.f_check := l_check
    }
    isCheck_0() {
        return this.f_check
    }
}


