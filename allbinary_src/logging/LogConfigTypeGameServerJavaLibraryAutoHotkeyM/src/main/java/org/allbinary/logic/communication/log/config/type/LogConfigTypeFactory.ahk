; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log.config.type

class LogConfigTypeFactory extends JObject {
    f_NO_DESCRIPTION := JNull
    f_INIT_SERVER := JNull
    f_LOBBY_SERVER := JNull
    f_GAME_SERVER := JNull
    f_GAME_SIMULATOR := JNull
    f_CUSTOM_TYPES := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LogConfigTypeFactory")
            return
        LogConfigTypeFactory.f_instance := LogConfigTypeFactory().jinit_LogConfigTypeFactory_0()
    }

    initFields_LogConfigTypeFactory() {
        this.f_NO_DESCRIPTION := "No Description"
        this.f_INIT_SERVER := LogConfigType().jinit_LogConfigType_2("Init Server", this.f_NO_DESCRIPTION)
        this.f_LOBBY_SERVER := LogConfigType().jinit_LogConfigType_2("Lobby Server", this.f_NO_DESCRIPTION)
        this.f_GAME_SERVER := LogConfigType().jinit_LogConfigType_2("Game Server", this.f_NO_DESCRIPTION)
        this.f_GAME_SIMULATOR := LogConfigType().jinit_LogConfigType_2("Game Simulator", this.f_NO_DESCRIPTION)
        this.f_CUSTOM_TYPES := LogConfigType().jinit_LogConfigType_2("Custom Types", this.f_NO_DESCRIPTION)
    }
    static getInstance_0() {
        return LogConfigTypeFactory.f_instance
    }
    jinit_LogConfigTypeFactory_0() {
        this.jinit_JObject_0()
        this.initFields_LogConfigTypeFactory()
        LogConfigTypes.f_LOGGING.add_1(this.f_INIT_SERVER)
        return this
    }
}


