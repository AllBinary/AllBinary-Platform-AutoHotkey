; Generated Code Do Not Modify
; package org.allbinary.business.context.configuration

class ContextConfigurationData extends JObject {
    f_NAME := JNull
    f_UNCRYPTED_EXTENSION := JNull
    f_ENCRYPTED_EXTENSION := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ContextConfigurationData")
            return
        ContextConfigurationData.f_instance := ContextConfigurationData().jinit_ContextConfigurationData_0()
    }

    initFields_ContextConfigurationData() {
        this.f_NAME := "CONTEXT_CONFIGURATION_NAME"
        this.f_UNCRYPTED_EXTENSION := CommonDataFileStrings.getInstance_0().f_UNCRYPTED_EXTENSION
        this.f_ENCRYPTED_EXTENSION := CommonDataFileStrings.getInstance_0().f_ENCRYPTED_EXTENSION
    }
    static getInstance_0() {
        return ContextConfigurationData.f_instance
    }
    jinit_ContextConfigurationData_0() {
        this.jinit_JObject_0()
        this.initFields_ContextConfigurationData()
        return this
    }
}


