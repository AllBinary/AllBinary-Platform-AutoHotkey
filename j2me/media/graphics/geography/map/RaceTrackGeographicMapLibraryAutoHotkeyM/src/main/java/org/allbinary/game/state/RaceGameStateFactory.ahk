; Generated Code Do Not Modify
; package org.allbinary.game.state

class RaceGameStateFactory extends JObject {
    f_START_GAME_STATE := JNull
    f_YELLOW_LIGHT_GAME_STATE := JNull
    f_RED_LIGHT_GAME_STATE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "RaceGameStateFactory")
            return
        RaceGameStateFactory.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_RaceGameStateFactory() {
        this.f_START_GAME_STATE := GameStateFactory.getInstance_0().createGameState_1("START_GAME_STATE")
        this.f_YELLOW_LIGHT_GAME_STATE := GameStateFactory.getInstance_0().createGameState_1("YELLOW_LIGHT_GAME_STATE")
        this.f_RED_LIGHT_GAME_STATE := GameStateFactory.getInstance_0().createGameState_1("RED_LIGHT_GAME_STATE")
    }

    jinit_RaceGameStateFactory_0() {
        this.jinit_JObject_0()
        this.initFields_RaceGameStateFactory()
        return this
    }
    static getInstance_0() {
        if ((JR.eq(RaceGameStateFactory.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            RaceGameStateFactory.f_instance := RaceGameStateFactory().jinit_RaceGameStateFactory_0()
        }
        return RaceGameStateFactory.f_instance
    }
}


