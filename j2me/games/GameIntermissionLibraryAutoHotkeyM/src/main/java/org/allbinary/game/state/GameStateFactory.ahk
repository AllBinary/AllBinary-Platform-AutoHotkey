; Generated Code Do Not Modify
; package org.allbinary.game.state

class GameStateFactory extends JObject {
    f_index := 0
    f_NO_GAME_STATE := JNull
    f_PLAYING_GAME_STATE := JNull
    f_SHOW_END_RESULT_GAME_STATE := JNull
    f_SHOW_HIGH_SCORE_GAME_STATE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameStateFactory")
            return
        GameStateFactory.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_GameStateFactory() {
        this.f_index := 0
        this.f_NO_GAME_STATE := this.createGameState_1("NO_GAME_STATE")
        this.f_PLAYING_GAME_STATE := this.createGameState_1("PLAYING_GAME_STATE")
        this.f_SHOW_END_RESULT_GAME_STATE := this.createGameState_1("SHOW_END_RESULT_GAME_STATE")
        this.f_SHOW_HIGH_SCORE_GAME_STATE := this.createGameState_1("SHOW_HIGH_SCORE_GAME_STATE")
    }
    static getInstance_0() {
        if ((JR.eq(GameStateFactory.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            GameStateFactory.f_instance := GameStateFactory().jinit_GameStateFactory_0()
        }
        return GameStateFactory.f_instance
    }
    jinit_GameStateFactory_0() {
        this.jinit_JObject_0()
        this.initFields_GameStateFactory()
        return this
    }
    createGameState_1(l_name) {
        return GameState().jinit_GameState_2(l_name, (this.f_index++))
    }
}


