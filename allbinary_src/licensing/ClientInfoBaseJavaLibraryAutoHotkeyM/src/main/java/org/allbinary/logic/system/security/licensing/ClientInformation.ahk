; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class ClientInformation extends JObject {
    static jinterfaces := " AbeClientInformationInterface "
    f_operatingSystemInterface := JNull
    f_tsUtil := JNull
    f_name := JNull
    f_shortName := JNull
    f_version := JNull
    f_specialName := JNull
    f_hardSale := false
    f_licenseId := JNull
    f_licenseServers := JNull

    initFields_ClientInformation() {
        this.f_operatingSystemInterface := NoOperatingSystem.f_NO_OPERATING_SYSTEM
        this.f_tsUtil := TsUtil.getInstance_0()
        this.f_hardSale := true
        this.f_licenseId := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_licenseServers := BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
    }
    jinit_ClientInformation_4(l_name, l_version, l_specialName, l_shortName) {
        this.jinit_JObject_0()
        this.initFields_ClientInformation()
        this.f_name := l_name
        this.f_version := l_version
        this.f_specialName := l_specialName
        this.f_shortName := StringMaker().jinit_StringMaker_0().append_1(l_shortName).append_1(CommonSeps.getInstance_0().f_UNDERSCORE).append_1(l_version).toString_0()
        this.init_0()
        return this
    }
    init_0() {
    }
    getOperatingSystemInterface_0() {
        return this.f_operatingSystemInterface
    }
    getName_0() {
        return this.f_name
    }
    getSpecialName_0() {
        return this.f_specialName
    }
    getVersion_0() {
        return this.f_version
    }
    getLicenseId_0() {
        return this.f_licenseId
    }
    getLicenseServers_0() {
        return this.f_licenseServers
    }
    getLicenseServer_1(l_index) {
        return this.f_licenseServers.f_objectArray[l_index + 1]
    }
    getNumberOfLicenseServers_0() {
        return this.f_licenseServers.size_0()
    }
    toHashtable_0() {
        l_abeClientInformationData := AbeClientInformationData.getInstance_0()
        l_genericOperatingSystem := this.getOperatingSystemInterface_0()
        l_clientInfoHashtable := StdUtil.getInstance_0().createHashtable_0()
        l_clientInfoHashtable.put_2(l_abeClientInformationData.f_NAME, this.f_name)
        l_clientInfoHashtable.put_2(l_abeClientInformationData.f_VERSION, this.f_version)
        l_clientInfoHashtable.put_2(l_abeClientInformationData.f_SPECIALNAME, this.f_specialName)
        l_clientInfoHashtable.put_2(l_abeClientInformationData.f_LICENSEID, this.getLicenseId_0())
        l_clientInfoHashtable.put_2(l_abeClientInformationData.f_OSNAME, l_genericOperatingSystem.getName_0())
        l_clientInfoHashtable.put_2(l_abeClientInformationData.f_OSARCH, l_genericOperatingSystem.getArch_0())
        l_clientInfoHashtable.put_2(l_abeClientInformationData.f_OSVERSION, l_genericOperatingSystem.getVersion_0())
        l_clientInfoHashtable.put_2(l_abeClientInformationData.f_OS, l_genericOperatingSystem.toString_0())
        l_hardwareInterface := SystemHardwareFactory.getInstance_0().getInstance_1(l_genericOperatingSystem)
        l_hardwareString := l_hardwareInterface.toString_0()
        l_clientInfoHashtable.put_2(l_abeClientInformationData.f_HARDWARE, l_hardwareString)
        return l_clientInfoHashtable
    }
    isSameId_1(l_alicenseId) {
        if ((this.f_tsUtil.compareTo_2(this.getLicenseId_0(), l_alicenseId) == 0)) {
            return true
        } else {
            return false
        }
    }
    isLargerOrDifferentServerList_1(l_list) {
        l_size := JR.i32(l_list.size_0() - 1)
        l_currentSize := JR.i32(this.f_licenseServers.size_0() - 1)
        if ((l_size > l_currentSize)) {
            return true
        }
        l_index := l_size
        jforN89916 := true
        while ((jforN89916 ? (jforN89916 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_newServerName := l_list.f_objectArray[l_index + 1]
            l_index2 := l_currentSize
            jforN89998 := true
            while ((jforN89998 ? (jforN89998 := false, true) : (l_index2--, true)) && ((l_index2 >= 0))) {
                l_nextOldServerName := this.f_licenseServers.f_objectArray[l_index + 1]
                if ((this.f_tsUtil.compareTo_2(l_newServerName, l_nextOldServerName) != 0)) {
                    return true
                }
            }
        }
        return false
    }
    setHardSale_1(l_hardSale) {
        this.f_hardSale := l_hardSale
    }
    isHardSale_0() {
        return this.f_hardSale
    }
    setOperatingSystemInterface_1(l_operatingSystemInterface) {
        this.f_operatingSystemInterface := l_operatingSystemInterface
    }
    setLicenseId_1(l_licenseId) {
        this.f_licenseId := l_licenseId
    }
    setLicenseServers_1(l_licenseServers) {
        this.f_licenseServers := l_licenseServers
    }
    toShortString_0() {
        return this.f_shortName
    }
}


