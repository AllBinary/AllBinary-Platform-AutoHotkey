; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing.client

class AbeLicenseClient extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_MINSERVERS := 0

    initFields_AbeLicenseClient() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_MINSERVERS := 3
    }
    jinit_AbeLicenseClient_0() {
        this.jinit_JObject_0()
        this.initFields_AbeLicenseClient()
        return this
    }
    get_1(l_abeClientInformation) {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_GET)
            l_xmlRpcAbeLicenseClient := XmlRpcAbeLicenseRetrievalClient().jinit_XmlRpcAbeLicenseRetrievalClient_1(l_abeClientInformation)
            l_abeLicenseInterface := l_xmlRpcAbeLicenseClient.get_1(JNull)
            l_licenseId := l_abeLicenseInterface.getLicenseId_0()
            l_servers := l_abeLicenseInterface.getServers_0()
            l_isNewLicenseId := false
            l_isBetterServerList := false
            l_stringValidationUtil := StringValidationUtil.getInstance_0()
            if ((l_stringValidationUtil.isEmpty_1(l_abeClientInformation.getLicenseId_0()) && (!l_abeClientInformation.isSameId_1(l_licenseId)))) {
                l_isNewLicenseId := true
            }
            if (((l_servers.size_0() >= this.f_MINSERVERS) && l_abeClientInformation.isLargerOrDifferentServerList_1(l_servers))) {
                l_isBetterServerList := true
            }
            if ((l_isBetterServerList || l_isNewLicenseId)) {
                l_initInfo := LicenseInitInfoUtil.getInstance_0().read_0()
                l_initInfo.setLicenseId_1(l_licenseId)
                l_initInfo.setServerList_1(l_servers)
                LicenseInitInfoUtil.getInstance_0().write_1(l_initInfo)
                l_abeClientInformation.init_0()
            }
            this.f_logUtil.putF_3(this.f_commonStrings.f_END, this, this.f_commonStrings.f_GET)
            return l_abeLicenseInterface
        } catch Any as jcaughtN69356e {
            jcaughtN69356 := JR.caught(jcaughtN69356e)
            if (JR.instanceOf(jcaughtN69356, "Exception")) {
                l_e := jcaughtN69356
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69356
            }
        }
    }
}


