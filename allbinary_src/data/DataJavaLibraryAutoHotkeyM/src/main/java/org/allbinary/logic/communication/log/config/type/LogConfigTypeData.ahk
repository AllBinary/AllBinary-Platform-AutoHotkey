; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log.config.type

class LogConfigTypeData extends JObject {
    f_NAME := JNull
    f_DESCRIPTION := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LogConfigTypeData")
            return
        LogConfigTypeData.f_instance := LogConfigTypeData().jinit_LogConfigTypeData_0()
    }

    initFields_LogConfigTypeData() {
        this.f_NAME := "LOG_CONFIG_TYPE_NAME"
        this.f_DESCRIPTION := "LOG_CONFIG_TYPE_DESCRIPTION"
    }
    static getInstance_0() {
        return LogConfigTypeData.f_instance
    }
    jinit_LogConfigTypeData_0() {
        this.jinit_JObject_0()
        this.initFields_LogConfigTypeData()
        return this
    }
}


