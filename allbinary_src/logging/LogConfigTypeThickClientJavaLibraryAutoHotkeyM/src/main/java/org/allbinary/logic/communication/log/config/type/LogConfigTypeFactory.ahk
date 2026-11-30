; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log.config.type

class LogConfigTypeFactory extends JObject {
    f_NO_DESCRIPTION := JNull
    f_OS := JNull
    f_FACTORYERROR := JNull
    f_FILE := JNull
    f_FILEERROR := JNull
    f_IDLOGGING := JNull
    f_REPLACE := JNull
    f_REPLACE_INFO := JNull
    f_REPLACEERROR := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LogConfigTypeFactory")
            return
        LogConfigTypeFactory.f_instance := LogConfigTypeFactory().jinit_LogConfigTypeFactory_0()
    }

    initFields_LogConfigTypeFactory() {
        this.f_NO_DESCRIPTION := "No Description"
        this.f_OS := LogConfigType().jinit_LogConfigType_2("Operating System", this.f_NO_DESCRIPTION)
        this.f_FACTORYERROR := LogConfigType().jinit_LogConfigType_2("Factory Error", this.f_NO_DESCRIPTION)
        this.f_FILE := LogConfigType().jinit_LogConfigType_2("File", this.f_NO_DESCRIPTION)
        this.f_FILEERROR := LogConfigType().jinit_LogConfigType_2("File Error", this.f_NO_DESCRIPTION)
        this.f_IDLOGGING := LogConfigType().jinit_LogConfigType_2("ID Logging", this.f_NO_DESCRIPTION)
        this.f_REPLACE := LogConfigType().jinit_LogConfigType_2("Replace", this.f_NO_DESCRIPTION)
        this.f_REPLACE_INFO := LogConfigType().jinit_LogConfigType_2("Replace Info", this.f_NO_DESCRIPTION)
        this.f_REPLACEERROR := LogConfigType().jinit_LogConfigType_2("Replace Error", this.f_NO_DESCRIPTION)
    }
    static getInstance_0() {
        return LogConfigTypeFactory.f_instance
    }
    jinit_LogConfigTypeFactory_0() {
        this.jinit_JObject_0()
        this.initFields_LogConfigTypeFactory()
        LogConfigTypes.f_LOGGING.add_1(this.f_OS)
        LogConfigTypes.f_LOGGING.add_1(this.f_FACTORYERROR)
        return this
    }
}


