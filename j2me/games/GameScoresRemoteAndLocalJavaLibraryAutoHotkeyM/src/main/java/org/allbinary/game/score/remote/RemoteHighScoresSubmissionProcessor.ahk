; Generated Code Do Not Modify
; package org.allbinary.game.score.remote

class RemoteHighScoresSubmissionProcessor extends JObject {
    static jinterfaces := " RemoteHighScoresSubmissionProcessorInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_noCrypt := JNull

    initFields_RemoteHighScoresSubmissionProcessor() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_noCrypt := NoCrypt().jinit_NoCrypt_0()
    }
    jinit_RemoteHighScoresSubmissionProcessor_0() {
        this.jinit_JObject_0()
        this.initFields_RemoteHighScoresSubmissionProcessor()
        return this
    }
    process_3(l_remoteHighScores, l_abeClientInformation, l_highScore) {
        try {
            this.f_logUtil.putF_3("Begin Remote HighScores Submission", this, this.f_commonStrings.f_PROCESS)
            l_gameInfoData := GameInfoData.getInstance_0()
            l_hashtable := l_abeClientInformation.toHashtable_0()
            HashtableUtil.getInstance_0().putAll_2(l_highScore.getGameInfo_0().toHashtable_0(), l_hashtable)
            l_hashtable.put_2(RemoteHighScoresData.getInstance_0().f_CUSTOMER_USER_NAME, "None")
            l_hashtable.put_2(RemoteHighScoresData.getInstance_0().f_DISPLAY_NAME, l_highScore.getName_0())
            l_hashtable.put_2(l_gameInfoData.f_SOFTWARE_INFORMATION, l_remoteHighScores.getSoftwareInformation_0().toString_0())
            l_hashtable.put_2(l_remoteHighScores.f_ASCENDING_9, l_remoteHighScores.getAscending_0().toString_0())
            l_displayInfoSingleton := DisplayInfoSingleton.getInstance_0()
            l_hashtable.put_2(l_displayInfoSingleton.f_ORIENTATION, BooleanFactory.getInstance_0().toStringb_1(l_displayInfoSingleton.isPortrait_0()))
            l_hashtable.put_2(RemoteHighScoresData.getInstance_0().f_GAME_CONFIGURATION, GameConfigurationCentral.getInstance_0().toString_0())
            l_hashtable.put_2(RemoteHighScoresData.getInstance_0().f_SCORE, Long.toString_1(l_highScore.getScore_0()))
            if (XmlRpcAbeClient.f_isOnline) {
                l_resultHashtable := XmlRpcRemoteHighScoresClient().jinit_XmlRpcRemoteHighScoresClient_3(l_abeClientInformation, "highscoresubmissionservicessl.php", "HighScoreSubmissionService.process").get_2(l_hashtable, this.f_noCrypt)
                l_remoteHighScores.update_1(l_resultHashtable)
            }
        } catch Any as jcaughtN71001e {
            jcaughtN71001 := JR.caught(jcaughtN71001e)
            if (JR.instanceOf(jcaughtN71001, "Exception")) {
                l_e := jcaughtN71001
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_PROCESS, l_e)
            } else {
                throw jcaughtN71001
            }
        }
    }
}


