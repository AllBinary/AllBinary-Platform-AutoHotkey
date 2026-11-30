; Generated Code Do Not Modify
; package org.allbinary.game.score

class LastFetchHighScoresFactory extends JObject {
    f_highScoresArray := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LastFetchHighScoresFactory")
            return
        LastFetchHighScoresFactory.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_LastFetchHighScoresFactory() {
        this.f_highScoresArray := NoHighScoresFactory.getInstance_0().f_NO_HIGH_SCORES
    }

    jinit_LastFetchHighScoresFactory_0() {
        this.jinit_JObject_0()
        this.initFields_LastFetchHighScoresFactory()
        return this
    }
    static getInstance_0() {
        if ((JR.eq(LastFetchHighScoresFactory.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            LastFetchHighScoresFactory.f_instance := LastFetchHighScoresFactory().jinit_LastFetchHighScoresFactory_0()
        }
        return LastFetchHighScoresFactory.f_instance
    }
}


