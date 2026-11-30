; Generated Code Do Not Modify
; package org.allbinary.game.score

class HighScoresHelperBase extends JObject {
    static jinterfaces := " HighScoresHelperBaseInterface "
    f_logUtil := JNull
    f_highScoresArrayP := JNull

    initFields_HighScoresHelperBase() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_highScoresArrayP := LastFetchHighScoresFactory.getInstance_0().f_highScoresArray
    }

    jinit_HighScoresHelperBase_0() {
        this.jinit_JObject_0()
        this.initFields_HighScoresHelperBase()
        return this
    }
    setHighScoresArray_1(l_highScoresArrayP) {
        if ((l_highScoresArrayP != JNull)) {
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_commonStrings.f_START).appendint_1(l_highScoresArrayP.Length).toString_0(), this, "setHighScoresArray")
        } else {
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.putF_3(l_commonStrings.f_START, this, "setHighScoresArray")
        }
        this.f_highScoresArrayP := l_highScoresArrayP
    }
    getNextHighScores_0() {
        return NullHighScoresSingletonFactory.getInstance_0()
    }
    isAnyHighScores_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    setSelectedHighScores_1(l_selectedHighScores) {
    }
    getSelectedHighScores_0() {
        return NullHighScoresSingletonFactory.getInstance_0()
    }
    getHighScoresArray_0() {
        return this.f_highScoresArrayP
    }
    selectHighScores_0() {
    }
}


