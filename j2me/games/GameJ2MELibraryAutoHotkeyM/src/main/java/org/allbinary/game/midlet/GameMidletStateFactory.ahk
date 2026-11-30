; Generated Code Do Not Modify
; package org.allbinary.game.midlet

class GameMidletStateFactory extends JObject {
    f_logUtil := JNull
    f_currentGameState := JNull
    static f_INSTANCE := JNull

    static __New() {
        if (this.Prototype.__Class != "GameMidletStateFactory")
            return
        GameMidletStateFactory.f_INSTANCE := GameMidletStateFactory().jinit_GameMidletStateFactory_0()
    }

    initFields_GameMidletStateFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_currentGameState := GameStateFactory.getInstance_0().f_NO_GAME_STATE
    }
    jinit_GameMidletStateFactory_0() {
        this.jinit_JObject_0()
        this.initFields_GameMidletStateFactory()
        return this
    }
    static getInstance_0() {
        return GameMidletStateFactory.f_INSTANCE
    }
    getCurrentGameState_0() {
        return this.f_currentGameState
    }
    setCurrentGameState_1(l_currentGameState) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(CommonLabels.getInstance_0().f_CURRENT).append_1(" GameState: ").append_1(StringUtil.getInstance_0().toString_1(l_currentGameState)).toString_0(), this, "setCurrentGameState")
        this.f_currentGameState := l_currentGameState
    }
}


