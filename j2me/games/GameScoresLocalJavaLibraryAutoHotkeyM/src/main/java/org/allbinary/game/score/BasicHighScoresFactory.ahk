; Generated Code Do Not Modify
; package org.allbinary.game.score

class BasicHighScoresFactory extends HighScoresBase {
    f_logUtil := JNull
    f_abeClientInformation := JNull
    f_highScoresArray := JNull
    f_TOP := JNull
    f_SCORES := JNull
    f_PERSONAL_HIGH_SCORES := JNull
    f_FETCH := JNull

    initFields_BasicHighScoresFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_highScoresArray := JR.newArray(1, JNull)
        this.f_TOP := "Top"
        this.f_SCORES := "Scores"
        this.f_PERSONAL_HIGH_SCORES := "Personal Top Scores"
        this.f_FETCH := "fetchHighScores"
    }
    jinit_BasicHighScoresFactory_2(l_abeClientInformation, l_softwareInformation) {
        this.jinit_HighScoresBase_0()
        this.initFields_BasicHighScoresFactory()
        this.f_abeClientInformation := l_abeClientInformation
        return this
    }
    fetchHighScores_2(l_gameInfo, l_highScoresResultsListener) {
        this.f_logUtil.putF_3("Getting Local HighScores", this, this.f_FETCH)
        this.fetchHighScoresPreload_3(l_gameInfo, l_highScoresResultsListener, true)
    }
    fetchHighScoresPreload_3(l_gameInfo, l_highScoresResultsListener, l_preload) {
        try {
            this.f_highScoresArray[1] := RecordStoreHighScores.getInstance_6(this.f_abeClientInformation, l_gameInfo, this.f_TOP, this.f_PERSONAL_HIGH_SCORES, this.f_SCORES, ScoreComparator().jinit_ScoreComparator_1(true))
            l_highScoresResultsListener.setHighScoresArray_1(this.f_highScoresArray)
        } catch Any as jcaughtN69724e {
            jcaughtN69724 := JR.caught(jcaughtN69724e)
            if (JR.instanceOf(jcaughtN69724, "Exception")) {
                l_e := jcaughtN69724
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_FETCH, l_e)
            } else {
                throw jcaughtN69724
            }
        }
    }
    createHighScoresHelper_0() {
        return HighScoresHelper2().jinit_HighScoresHelper2_0()
    }
    static loaded_1(l_index2) {
        if ((l_index2 >= 0)) {
            return true
        }
        return false
    }
}


