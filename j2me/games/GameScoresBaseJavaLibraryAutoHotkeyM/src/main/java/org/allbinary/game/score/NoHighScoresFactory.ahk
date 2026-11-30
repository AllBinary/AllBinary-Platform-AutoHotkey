; Generated Code Do Not Modify
; package org.allbinary.game.score

class NoHighScoresFactory extends HighScoresBase {
    f_logUtil := JNull
    f_NO_HIGH_SCORES := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "NoHighScoresFactory")
            return
        NoHighScoresFactory.f_instance := NoHighScoresFactory().jinit_NoHighScoresFactory_0()
    }

    initFields_NoHighScoresFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_NO_HIGH_SCORES := JR.newArray(0, JNull)
    }
    static getInstance_0() {
        return NoHighScoresFactory.f_instance
    }
    jinit_NoHighScoresFactory_0() {
        this.jinit_HighScoresBase_0()
        this.initFields_NoHighScoresFactory()
        return this
    }
    fetchHighScores_2(l_gameInfo, l_highScoresResultsListener) {
        this.f_logUtil.putF_3("Getting No HighScores", this, "fetchHighScores")
        l_highScoresResultsListener.setHighScoresArray_1(this.f_NO_HIGH_SCORES)
    }
    createHighScoresHelper_0() {
        return HighScoresHelperBase().jinit_HighScoresHelperBase_0()
    }
}


