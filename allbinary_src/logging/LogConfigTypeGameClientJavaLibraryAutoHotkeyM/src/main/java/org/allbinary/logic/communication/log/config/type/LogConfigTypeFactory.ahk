; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log.config.type

class LogConfigTypeFactory extends JObject {
    f_NO_DESCRIPTION := JNull
    f_OS := JNull
    f_FACTORYERROR := JNull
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


