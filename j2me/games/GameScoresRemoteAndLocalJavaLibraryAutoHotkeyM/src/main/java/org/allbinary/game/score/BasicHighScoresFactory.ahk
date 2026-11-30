; Generated Code Do Not Modify
; package org.allbinary.game.score

class BasicHighScoresFactory extends HighScoresBase {
    f_logUtil := JNull
    f_abeClientInformation := JNull
    f_softwareInformation := JNull
    f_highScoresArray := JNull
    f_TOP := JNull
    f_SCORES := JNull
    f_PERSONAL_HIGH_SCORES := JNull
    f_WORLD_TOP_SCORES := JNull
    f_FETCH := JNull

    initFields_BasicHighScoresFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_highScoresArray := JR.newArray(2, JNull)
        this.f_TOP := "Top"
        this.f_SCORES := "Scores"
        this.f_PERSONAL_HIGH_SCORES := "Personal Top Scores"
        this.f_WORLD_TOP_SCORES := "World Top Scores"
        this.f_FETCH := "fetchHighScores"
    }
    jinit_BasicHighScoresFactory_2(l_abeClientInformation, l_softwareInformation) {
        this.jinit_HighScoresBase_0()
        this.initFields_BasicHighScoresFactory()
        this.f_abeClientInformation := l_abeClientInformation
        this.f_softwareInformation := l_softwareInformation
        return this
    }
    fetchHighScores_2(l_gameInfo, l_highScoresResultsListener) {
        this.f_logUtil.putF_3("Getting Remote/Local HighScores", this, this.f_FETCH)
        this.fetchHighScoresPreload_3(l_gameInfo, l_highScoresResultsListener, true)
    }
    fetchHighScoresPreload_3(l_gameInfo, l_highScoresResultsListener, l_preload) {
        SecondaryThreadPool.getInstance_0().runTask_1(BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1().jinit_BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1_4(l_gameInfo, l_preload, l_highScoresResultsListener, this))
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

class BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1 extends ARunnable {
    f_gameInfo := JNull
    f_preload := false
    f_highScoresResultsListener := JNull
    f_jouter := JNull

    initFields_BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1() {
    }
        jinit_BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1_4(l_gameInfo, l_preload, l_highScoresResultsListener, l_jouter) {
            this.jinit_ARunnable_0()
            this.initFields_BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1()
            this.f_gameInfo := l_gameInfo
            this.f_preload := l_preload
            this.f_highScoresResultsListener := l_highScoresResultsListener
            this.f_jouter := l_jouter
            return this
        }
        run_0() {
            l_logUtil := LogUtil.getInstance_0()
            try {
                l_logUtil.putF_3(this.f_jouter.f_commonStrings.f_START, this, this.f_jouter.f_FETCH)
                this.f_jouter.f_highScoresArray[1] := RecordStoreHighScores.getInstance_6(this.f_jouter.f_abeClientInformation, this.f_gameInfo, this.f_jouter.f_TOP, this.f_jouter.f_PERSONAL_HIGH_SCORES, this.f_jouter.f_SCORES, ScoreComparator().jinit_ScoreComparator_1(true))
                l_gameType := this.f_gameInfo.getGameType_0()
                l_gameTypeFactory := GameTypeFactory.getInstance_0()
                l_gameInfo2 := this.f_gameInfo
                if (((JR.eq(l_gameType, l_gameTypeFactory.f_SINGLE_PLAYER)) || (JR.eq(l_gameType, l_gameTypeFactory.f_BOT)))) {
                    l_gameInfo2 := BasicHighScoresGameInfoFactory.getInstance_0().f_SINGLE_PLAYER_SERVER
                } else if ((JR.eq(l_gameType, l_gameTypeFactory.f_MULTI_PLAYER))) {
                    l_gameInfo2 := BasicHighScoresGameInfoFactory.getInstance_0().f_MULTI_PLAYER_SERVER
                }
                this.f_jouter.f_highScoresArray[2] := RemoteHighScores.getInstancePreload_7(this.f_jouter.f_abeClientInformation, this.f_jouter.f_softwareInformation, l_gameInfo2, this.f_jouter.f_WORLD_TOP_SCORES, this.f_jouter.f_SCORES, BooleanFactory.getInstance_0().f_FALSE, this.f_preload)
                l_logUtil.putF_3(this.f_jouter.f_commonStrings.f_END, this, this.f_jouter.f_FETCH)
                LastFetchHighScoresFactory.getInstance_0().f_highScoresArray := this.f_jouter.f_highScoresArray
                this.f_highScoresResultsListener.setHighScoresArray_1(this.f_jouter.f_highScoresArray)
            } catch Any as jcaughtN71421e {
                jcaughtN71421 := JR.caught(jcaughtN71421e)
                if (JR.instanceOf(jcaughtN71421, "Exception")) {
                    l_e := jcaughtN71421
                l_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_jouter.f_FETCH, l_e)
                } else {
                    throw jcaughtN71421
                }
            }
        }
}


