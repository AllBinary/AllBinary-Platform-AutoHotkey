; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log.config.type

class LogConfigTypesData extends JObject {
    f_NAME := JNull
    f_DESCRIPTION := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LogConfigTypesData")
            return
        LogConfigTypesData.f_instance := LogConfigTypesData().jinit_LogConfigTypesData_0()
    }

    initFields_LogConfigTypesData() {
        this.f_NAME := "LOG_CONFIG_TYPES_NAME"
        this.f_DESCRIPTION := "LOG_CONFIG_TYPES_DESCRIPTION"
    }

    jinit_LogConfigTypesData_0() {
        this.jinit_JObject_0()
        this.initFields_LogConfigTypesData()
        return this
    }
    static getInstance_0() {
        return LogConfigTypesData.f_instance
    }
}


