; Generated Code Do Not Modify
; package org.allbinary.game

class GameInfoData extends JObject {
    f_GAME_TYPE := JNull
    f_GAME_MODE := JNull
    f_PLAYER_TYPE := JNull
    f_HIGHEST_LEVEL := JNull
    f_CURRENT_LEVEL := JNull
    f_SOFTWARE_INFORMATION := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameInfoData")
            return
        GameInfoData.f_instance := GameInfoData().jinit_GameInfoData_0()
    }

    initFields_GameInfoData() {
        this.f_GAME_TYPE := "GAME_TYPE"
        this.f_GAME_MODE := "GAME_MODE"
        this.f_PLAYER_TYPE := "PLAYER_TYPE"
        this.f_HIGHEST_LEVEL := "HIGHEST_LEVEL"
        this.f_CURRENT_LEVEL := "CURRENT_LEVEL"
        this.f_SOFTWARE_INFORMATION := "SOFTWARE_INFORMATION"
    }
    static getInstance_0() {
        return GameInfoData.f_instance
    }
    jinit_GameInfoData_0() {
        this.jinit_JObject_0()
        this.initFields_GameInfoData()
        return this
    }
}


