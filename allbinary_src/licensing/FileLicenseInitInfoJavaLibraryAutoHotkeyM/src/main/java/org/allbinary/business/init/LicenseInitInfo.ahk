; Generated Code Do Not Modify
; package org.allbinary.business.init

class LicenseInitInfo extends JObject {
    f_id := JNull
    f_serverVector := JNull

    initFields_LicenseInitInfo() {
        this.f_id := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_serverVector := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_LicenseInitInfo_0() {
        this.jinit_JObject_0()
        this.initFields_LicenseInitInfo()
        return this
    }
    getLicenseId_0() {
        return this.f_id
    }
    getServer_1(l_index) {
        return this.f_serverVector.f_objectArray[l_index + 1]
    }
    getNumberOfServers_0() {
        return this.f_serverVector.size_0()
    }
    setLicenseId_1(l_value) {
        this.f_id := l_value
    }
    clearServers_0() {
        this.f_serverVector := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    setServer_2(l_value, l_index) {
        this.f_serverVector.addAt_2(l_index, l_value)
    }
    addServer_1(l_value) {
        this.f_serverVector.add_1(l_value)
    }
    getServerList_0() {
        return this.f_serverVector
    }
    setServerList_1(l_servers) {
        if ((JR.eq(DebugFactory.getInstance_0(), NoDebug.getInstance_0()))) {
            this.f_serverVector := l_servers
        }
    }
}


