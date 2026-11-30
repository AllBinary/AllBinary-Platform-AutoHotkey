; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log.config

class LogConfigData extends JObject {
    f_NAME := JNull
    f_DESCRIPTION := JNull
    f_FILE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LogConfigData")
            return
        LogConfigData.f_instance := LogConfigData().jinit_LogConfigData_0()
    }

    initFields_LogConfigData() {
        this.f_NAME := "LOG_CONFIG_NAME"
        this.f_DESCRIPTION := "LOG_CONFIG_DESCRIPTION"
        this.f_FILE := "LOG_CONFIG_FILE"
    }
    static getInstance_0() {
        return LogConfigData.f_instance
    }
    jinit_LogConfigData_0() {
        this.jinit_JObject_0()
        this.initFields_LogConfigData()
        return this
    }
}


