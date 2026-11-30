; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.configuration.server

class EmailServerConfigurationMapping extends JObject {
    static jinterfaces := " TableMappingInterface "
    f_emailServerConfigurationInterface := JNull

    initFields_EmailServerConfigurationMapping() {
    }
    jinit_EmailServerConfigurationMapping_1(l_emailServerConfigurationInterface) {
        this.jinit_JObject_0()
        this.initFields_EmailServerConfigurationMapping()
        this.f_emailServerConfigurationInterface := l_emailServerConfigurationInterface
        return this
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(EmailServerConfigurationData.f_SERVER, this.f_emailServerConfigurationInterface.getSmtpServer_0())
        l_hashMap.put_2(EmailServerConfigurationData.f_ACCOUNT, this.f_emailServerConfigurationInterface.getAccountName_0())
        l_hashMap.put_2(EmailServerConfigurationData.f_PASSWORD, this.f_emailServerConfigurationInterface.getPassword_0())
        return l_hashMap
    }
    getKey_0() {
        return EmailServerConfigurationData.f_NAME
    }
    toVector_0() {
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_vector.add_1(this.f_emailServerConfigurationInterface.getSmtpServer_0())
        return l_vector
    }
}


