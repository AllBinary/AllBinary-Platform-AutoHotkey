; Generated Code Do Not Modify
; package org.allbinary.business.user.modules.configuration

class UserConfigurationData extends JObject {
    static f_NAME := "USER_CONFIGURATION_NAME"
    static f_UNCRYPTED_EXTENSION := JNull
    static f_ENCRYPTED_EXTENSION := JNull

    static __New() {
        if (this.Prototype.__Class != "UserConfigurationData")
            return
        UserConfigurationData.f_UNCRYPTED_EXTENSION := CommonDataFileStrings.getInstance_0().f_UNCRYPTED_EXTENSION
        UserConfigurationData.f_ENCRYPTED_EXTENSION := CommonDataFileStrings.getInstance_0().f_ENCRYPTED_EXTENSION
    }

    initFields_UserConfigurationData() {
    }
    jinit_UserConfigurationData_0() {
        this.jinit_JObject_0()
        this.initFields_UserConfigurationData()
        return this
    }
}


