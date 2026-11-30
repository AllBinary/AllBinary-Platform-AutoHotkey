; Generated Code Do Not Modify
; package org.allbinary.logic.communication.ftp.configuration

class FtpConfiguration extends JObject {
    static jinterfaces := " FtpConfigurationInterface "
    f_ftpServer := JNull
    f_ftpPath := JNull
    f_ftpUserName := JNull
    f_ftpPassword := JNull

    initFields_FtpConfiguration() {
    }
    jinit_FtpConfiguration_0() {
        this.jinit_JObject_0()
        this.initFields_FtpConfiguration()
        return this
    }
    jinit_FtpConfiguration_1(l_hashMap) {
        this.jinit_JObject_0()
        this.initFields_FtpConfiguration()
        this.f_ftpServer := l_hashMap.get_1(FtpConfigurationData.f_SERVER)
        this.f_ftpPath := l_hashMap.get_1(FtpConfigurationData.f_PATH)
        this.f_ftpUserName := l_hashMap.get_1(FtpConfigurationData.f_USERNAME)
        this.f_ftpPassword := l_hashMap.get_1(FtpConfigurationData.f_PASSWORD)
        return this
    }
    getServer_0() {
        return this.f_ftpServer
    }
    getPath_0() {
        return this.f_ftpPath
    }
    getUserName_0() {
        return this.f_ftpUserName
    }
    getPassword_0() {
        return this.f_ftpPassword
    }
    setServer_1(l_value) {
        this.f_ftpServer := l_value
    }
    setPath_1(l_value) {
        this.f_ftpPath := l_value
    }
    setUserName_1(l_value) {
        this.f_ftpUserName := l_value
    }
    setPassword_1(l_value) {
        this.f_ftpPassword := l_value
    }
}


