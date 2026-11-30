; Generated Code Do Not Modify
; package org.allbinary.game

class BasicHighScoresGameInfoFactory extends JObject {
    f_MULTI_PLAYER_SERVER := JNull
    f_SINGLE_PLAYER_SERVER := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicHighScoresGameInfoFactory")
            return
        BasicHighScoresGameInfoFactory.f_SINGLETON := BasicHighScoresGameInfoFactory().jinit_BasicHighScoresGameInfoFactory_0()
    }

    initFields_BasicHighScoresGameInfoFactory() {
        this.f_MULTI_PLAYER_SERVER := GameInfo().jinit_GameInfo_5(GameTypeFactory.getInstance_0().f_MULTI_PLAYER, GameMode.f_SERVER, PlayerTypesFactory.getInstance_0().f_PLAYER_TYPE_ONE, 0, 0)
        this.f_SINGLE_PLAYER_SERVER := GameInfo().jinit_GameInfo_5(GameTypeFactory.getInstance_0().f_SINGLE_PLAYER, GameMode.f_SERVER, PlayerTypesFactory.getInstance_0().f_PLAYER_TYPE_ONE, 0, 0)
    }

    jinit_BasicHighScoresGameInfoFactory_0() {
        this.jinit_JObject_0()
        this.initFields_BasicHighScoresGameInfoFactory()
        return this
    }
    static getInstance_0() {
        return BasicHighScoresGameInfoFactory.f_SINGLETON
    }
}


