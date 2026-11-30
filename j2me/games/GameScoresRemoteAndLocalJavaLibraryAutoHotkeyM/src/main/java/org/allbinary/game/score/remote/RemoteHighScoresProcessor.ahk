; Generated Code Do Not Modify
; package org.allbinary.game.score.remote

class RemoteHighScoresProcessor extends JObject {
    static jinterfaces := " RemoteHighScoresProcessorInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_noCrypt := JNull

    initFields_RemoteHighScoresProcessor() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_noCrypt := NoCrypt().jinit_NoCrypt_0()
    }
    jinit_RemoteHighScoresProcessor_0() {
        this.jinit_JObject_0()
        this.initFields_RemoteHighScoresProcessor()
        return this
    }
    process_3(l_remoteHighScores, l_abeClientInformation, l_gameInfo) {
        this.f_logUtil.putF_3("Begin Remote HighScores Retrieval", this, this.f_commonStrings.f_PROCESS)
        l_gameInfoData := GameInfoData.getInstance_0()
        l_hashtable := l_abeClientInformation.toHashtable_0()
        HashtableUtil.getInstance_0().putAll_2(l_gameInfo.toHashtable_0(), l_hashtable)
        l_hashtable.put_2(l_gameInfoData.f_SOFTWARE_INFORMATION, l_remoteHighScores.getSoftwareInformation_0().toString_0())
        l_hashtable.put_2(l_remoteHighScores.f_ASCENDING_9, l_remoteHighScores.getAscending_0().toString_0())
        l_displayInfoSingleton := DisplayInfoSingleton.getInstance_0()
        l_hashtable.put_2(l_displayInfoSingleton.f_ORIENTATION, BooleanFactory.getInstance_0().toStringb_1(l_displayInfoSingleton.isPortrait_0()))
        l_hashtable.put_2(RemoteHighScoresData.getInstance_0().f_GAME_CONFIGURATION, GameConfigurationCentral.getInstance_0().toString_0())
        if (XmlRpcAbeClient.f_isOnline) {
            l_resultHashtable := XmlRpcRemoteHighScoresClient().jinit_XmlRpcRemoteHighScoresClient_3(l_abeClientInformation, "highscoresservicessl.php", "HighScoresService.process").get_2(l_hashtable, this.f_noCrypt)
            l_remoteHighScores.update_1(l_resultHashtable)
        }
    }
}


