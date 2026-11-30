; Generated Code Do Not Modify
; package org.allbinary.game.configuration.persistance

class GameConfigurationPersistanceSingleton extends KeyValuePersistance {
    static f_GAME_PERSISTANCE := JNull

    static __New() {
        if (this.Prototype.__Class != "GameConfigurationPersistanceSingleton")
            return
        GameConfigurationPersistanceSingleton.f_GAME_PERSISTANCE := GameConfigurationPersistanceSingleton().jinit_GameConfigurationPersistanceSingleton_0()
    }

    initFields_GameConfigurationPersistanceSingleton() {
    }
    static getInstance_0() {
        return GameConfigurationPersistanceSingleton.f_GAME_PERSISTANCE
    }
    jinit_GameConfigurationPersistanceSingleton_0() {
        this.jinit_KeyValuePersistance_1(GamePersistanceStrings.getInstance_0().f_SAVED_GAME_CONFIGURATION_RECORD_ID)
        this.initFields_GameConfigurationPersistanceSingleton()
        return this
    }
}


