; Generated Code Do Not Modify
; package org.allbinary.logic.communication.ftp.configuration

class FtpConfigurationMapping extends JObject {
    static jinterfaces := " TableMappingInterface "
    f_ftpConfigurationInterface := JNull

    initFields_FtpConfigurationMapping() {
    }
    jinit_FtpConfigurationMapping_1(l_ftpConfigurationInterface) {
        this.jinit_JObject_0()
        this.initFields_FtpConfigurationMapping()
        this.f_ftpConfigurationInterface := l_ftpConfigurationInterface
        return this
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(FtpConfigurationData.f_SERVER, this.f_ftpConfigurationInterface.getServer_0())
        l_hashMap.put_2(FtpConfigurationData.f_USERNAME, this.f_ftpConfigurationInterface.getUserName_0())
        l_hashMap.put_2(FtpConfigurationData.f_PASSWORD, this.f_ftpConfigurationInterface.getPassword_0())
        l_hashMap.put_2(FtpConfigurationData.f_PATH, this.f_ftpConfigurationInterface.getPath_0())
        return l_hashMap
    }
    getKey_0() {
        return FtpConfigurationData.f_NAME
    }
    toVector_0() {
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_vector.add_1(this.f_ftpConfigurationInterface.getServer_0())
        l_vector.add_1(this.f_ftpConfigurationInterface.getUserName_0())
        l_vector.add_1(this.f_ftpConfigurationInterface.getPassword_0())
        l_vector.add_1(this.f_ftpConfigurationInterface.getPath_0())
        return l_vector
    }
}


