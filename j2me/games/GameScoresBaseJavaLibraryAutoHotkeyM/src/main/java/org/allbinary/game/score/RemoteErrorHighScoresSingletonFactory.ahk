; Generated Code Do Not Modify
; package org.allbinary.game.score

class RemoteErrorHighScoresSingletonFactory extends JObject {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "RemoteErrorHighScoresSingletonFactory")
            return
        RemoteErrorHighScoresSingletonFactory.f_SINGLETON := HighScores().jinit_HighScores_3(CommonStrings.getInstance_0().f_LOADING, "Remote High Scores Did Not Load", CommonStrings.getInstance_0().f_PERIODS)
    }

    initFields_RemoteErrorHighScoresSingletonFactory() {
    }

    jinit_RemoteErrorHighScoresSingletonFactory_0() {
        this.jinit_JObject_0()
        this.initFields_RemoteErrorHighScoresSingletonFactory()
        return this
    }
    static getInstance_0() {
        return RemoteErrorHighScoresSingletonFactory.f_SINGLETON
    }
}


