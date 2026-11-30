; Generated Code Do Not Modify
; package org.allbinary.game.configuration.persistance

class GamePersistanceSingleton extends KeyValuePersistance {
    static f_GAME_PERSISTANCE := JNull

    static __New() {
        if (this.Prototype.__Class != "GamePersistanceSingleton")
            return
        GamePersistanceSingleton.f_GAME_PERSISTANCE := GamePersistanceSingleton().jinit_GamePersistanceSingleton_0()
    }

    initFields_GamePersistanceSingleton() {
    }
    static getInstance_0() {
        return GamePersistanceSingleton.f_GAME_PERSISTANCE
    }
    jinit_GamePersistanceSingleton_0() {
        this.jinit_KeyValuePersistance_1(GamePersistanceStrings.getInstance_0().f_SAVED_GAME_RECORD_ID)
        this.initFields_GamePersistanceSingleton()
        return this
    }
}


