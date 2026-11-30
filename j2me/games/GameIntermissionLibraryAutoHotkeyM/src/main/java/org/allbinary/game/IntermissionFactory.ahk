; Generated Code Do Not Modify
; package org.allbinary.game

class IntermissionFactory extends JObject {
    f_START_LEVEL_INTERMISSION_GAME_STATE := JNull
    f_WAIT_LEVEL_INTERMISSION_GAME_STATE := JNull
    f_SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE := JNull
    f_SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "IntermissionFactory")
            return
        IntermissionFactory.f_instance := IntermissionFactory().jinit_IntermissionFactory_0()
    }

    initFields_IntermissionFactory() {
        this.f_START_LEVEL_INTERMISSION_GAME_STATE := GameStateFactory.getInstance_0().createGameState_1("START_LEVEL_INTERMISSION_GAME_STATE")
        this.f_WAIT_LEVEL_INTERMISSION_GAME_STATE := GameStateFactory.getInstance_0().createGameState_1("WAIT_LEVEL_INTERMISSION_GAME_STATE")
        this.f_SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE := GameStateFactory.getInstance_0().createGameState_1("SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE")
        this.f_SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE := GameStateFactory.getInstance_0().createGameState_1("SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE")
    }

    jinit_IntermissionFactory_0() {
        this.jinit_JObject_0()
        this.initFields_IntermissionFactory()
        return this
    }
    static getInstance_0() {
        return IntermissionFactory.f_instance
    }
}


