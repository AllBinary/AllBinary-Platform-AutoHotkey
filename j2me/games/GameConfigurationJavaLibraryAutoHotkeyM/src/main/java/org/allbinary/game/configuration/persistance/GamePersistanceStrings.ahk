; Generated Code Do Not Modify
; package org.allbinary.game.configuration.persistance

class GamePersistanceStrings extends JObject {
    f_SAVED_GAME_RECORD_ID := JNull
    f_SAVED_GAME_CONFIGURATION_RECORD_ID := JNull
    f_DEFAULT_INPUT_MAPPING_RECORD_ID := JNull
    f_SAVED_INPUT_CONFIGURATION_RECORD_ID := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GamePersistanceStrings")
            return
        GamePersistanceStrings.f_instance := GamePersistanceStrings().jinit_GamePersistanceStrings_0()
    }

    initFields_GamePersistanceStrings() {
        this.f_SAVED_GAME_RECORD_ID := "_SG"
        this.f_SAVED_GAME_CONFIGURATION_RECORD_ID := "_SGC"
        this.f_DEFAULT_INPUT_MAPPING_RECORD_ID := "_DIM"
        this.f_SAVED_INPUT_CONFIGURATION_RECORD_ID := "_SIC"
    }

    jinit_GamePersistanceStrings_0() {
        this.jinit_JObject_0()
        this.initFields_GamePersistanceStrings()
        return this
    }
    static getInstance_0() {
        return GamePersistanceStrings.f_instance
    }
}


