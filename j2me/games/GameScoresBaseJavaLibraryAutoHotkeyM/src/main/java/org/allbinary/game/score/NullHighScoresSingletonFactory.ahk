; Generated Code Do Not Modify
; package org.allbinary.game.score

class NullHighScoresSingletonFactory extends JObject {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "NullHighScoresSingletonFactory")
            return
        NullHighScoresSingletonFactory.f_SINGLETON := HighScores().jinit_HighScores_3(CommonStrings.getInstance_0().f_LOADING, "High Scores Not Loaded", CommonStrings.getInstance_0().f_PERIODS)
    }

    initFields_NullHighScoresSingletonFactory() {
    }

    jinit_NullHighScoresSingletonFactory_0() {
        this.jinit_JObject_0()
        this.initFields_NullHighScoresSingletonFactory()
        return this
    }
    static getInstance_0() {
        return NullHighScoresSingletonFactory.f_SINGLETON
    }
}


