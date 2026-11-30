; Generated Code Do Not Modify
; package org.allbinary.game

class PlayerTypesFactory extends JObject {
    f_PLAYER_TYPE_ONE := JNull
    f_PLAYER_TYPE_TWO := JNull
    f_PLAYER_TYPE_THREE := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "PlayerTypesFactory")
            return
        PlayerTypesFactory.f_SINGLETON := PlayerTypesFactory().jinit_PlayerTypesFactory_0()
    }

    initFields_PlayerTypesFactory() {
        this.f_PLAYER_TYPE_ONE := PlayerType().jinit_PlayerType_2("Player Type One", 0)
        this.f_PLAYER_TYPE_TWO := PlayerType().jinit_PlayerType_2("Player Type Two", 1)
        this.f_PLAYER_TYPE_THREE := PlayerType().jinit_PlayerType_2("Player Type Three", 2)
    }

    jinit_PlayerTypesFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PlayerTypesFactory()
        return this
    }
    static getInstance_0() {
        return PlayerTypesFactory.f_SINGLETON
    }
}


