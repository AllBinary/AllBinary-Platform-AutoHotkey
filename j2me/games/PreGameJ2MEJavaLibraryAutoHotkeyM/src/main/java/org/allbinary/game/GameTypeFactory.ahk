; Generated Code Do Not Modify
; package org.allbinary.game

class GameTypeFactory extends JObject {
    f_NULL_GAME_TYPE_ARRAY := JNull
    f_NONE := JNull
    f_SINGLE_PLAYER := JNull
    f_MULTI_PLAYER := JNull
    f_BOT := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameTypeFactory")
            return
        GameTypeFactory.f_instance := GameTypeFactory().jinit_GameTypeFactory_0()
    }

    initFields_GameTypeFactory() {
        this.f_NULL_GAME_TYPE_ARRAY := JR.newArray(0, JNull)
        this.f_NONE := GameType().jinit_GameType_1(StringUtil.getInstance_0().f_NULL_STRING)
        this.f_SINGLE_PLAYER := GameType().jinit_GameType_1("Single Player")
        this.f_MULTI_PLAYER := GameType().jinit_GameType_1("Multi Player")
        this.f_BOT := GameType().jinit_GameType_1("Artificial Player")
    }

    jinit_GameTypeFactory_0() {
        this.jinit_JObject_0()
        this.initFields_GameTypeFactory()
        return this
    }
    static getInstance_0() {
        return GameTypeFactory.f_instance
    }
}


