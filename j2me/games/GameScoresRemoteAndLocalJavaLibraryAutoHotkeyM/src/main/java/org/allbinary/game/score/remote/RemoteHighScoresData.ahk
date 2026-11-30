; Generated Code Do Not Modify
; package org.allbinary.game.score.remote

class RemoteHighScoresData extends JObject {
    f_HIGH_SCORES := JNull
    f_CUSTOMER_USER_NAME := JNull
    f_DISPLAY_NAME := JNull
    f_SCORE := JNull
    f_GAME_INFO := JNull
    f_GAME_CONFIGURATION := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "RemoteHighScoresData")
            return
        RemoteHighScoresData.f_SINGLETON := RemoteHighScoresData().jinit_RemoteHighScoresData_0()
    }

    initFields_RemoteHighScoresData() {
        this.f_HIGH_SCORES := "HIGH_SCORES"
        this.f_CUSTOMER_USER_NAME := "CUSTOMER_USER_NAME"
        this.f_DISPLAY_NAME := "DISPLAY_NAME"
        this.f_SCORE := "SCORE"
        this.f_GAME_INFO := "GAME_INFO"
        this.f_GAME_CONFIGURATION := "GAME_CONFIGURATION"
    }

    jinit_RemoteHighScoresData_0() {
        this.jinit_JObject_0()
        this.initFields_RemoteHighScoresData()
        return this
    }
    static getInstance_0() {
        return RemoteHighScoresData.f_SINGLETON
    }
}


