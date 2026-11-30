; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log.config

class LogConfigsData extends JObject {
    f_NAME := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LogConfigsData")
            return
        LogConfigsData.f_instance := LogConfigsData().jinit_LogConfigsData_0()
    }

    initFields_LogConfigsData() {
        this.f_NAME := "LOG_CONFIGS_NAME"
    }

    jinit_LogConfigsData_0() {
        this.jinit_JObject_0()
        this.initFields_LogConfigsData()
        return this
    }
    static getInstance_0() {
        return LogConfigsData.f_instance
    }
}


