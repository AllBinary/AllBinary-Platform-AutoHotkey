; Generated Code Do Not Modify
; package org.allbinary.game.score.remote

class RemoteHighScores extends HighScores {
    f_logUtil := JNull
    f_enumerationUtil := JNull
    f_abeClientInformation := JNull
    f_softwareInformation := JNull
    f_ascending_0 := JNull
    f_ASCENDING_9 := JNull
    static f_hashTable := JNull

    static __New() {
        if (this.Prototype.__Class != "RemoteHighScores")
            return
        RemoteHighScores.f_hashTable := StdUtil.getInstance_0().createHashtable_0()
    }

    initFields_RemoteHighScores() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_enumerationUtil := EnumerationUtil.getInstance_0()
        this.f_ASCENDING_9 := "ASCENDING"
    }
    jinit_RemoteHighScores_7(l_abeClientInformation, l_softwareInformation, l_gameInfo, l_heading, l_columnTwoHeading, l_ascending, l_preload) {
        this.jinit_HighScores_3(l_gameInfo.toString_0(), l_heading, l_columnTwoHeading)
        this.initFields_RemoteHighScores()
        this.f_abeClientInformation := l_abeClientInformation
        this.f_softwareInformation := l_softwareInformation
        this.setAscending_1(l_ascending)
        if (l_preload) {
            RemoteHighScoresProcessorFactory.getInstance_0().process_3(this, this.f_abeClientInformation, l_gameInfo)
        }
        return this
    }
    static getInstance_6(l_abeClientInformation, l_softwareInformation, l_gameInfo, l_heading, l_columnTwoHeading, l_isAscending) {
        return RemoteHighScores.getInstancePreload_7(l_abeClientInformation, l_softwareInformation, l_gameInfo, l_heading, l_columnTwoHeading, l_isAscending, true)
    }
    static getInstancePreload_7(l_abeClientInformation, l_softwareInformation, l_gameInfo, l_heading, l_columnTwoHeading, l_isAscending, l_preload) {
        l_logUtil := LogUtil.getInstance_0()
        try {
            l_highScores := RemoteHighScores.f_hashTable.get_1(l_gameInfo)
            if ((l_highScores == JNull)) {
                l_highScores := RemoteHighScores().jinit_RemoteHighScores_7(l_abeClientInformation, l_softwareInformation, l_gameInfo, l_heading, l_columnTwoHeading, l_isAscending, l_preload)
                RemoteHighScores.f_hashTable.put_2(l_gameInfo, l_highScores)
            }
            return l_highScores
        } catch Any as jcaughtN71484e {
            jcaughtN71484 := JR.caught(jcaughtN71484e)
            if (JR.instanceOf(jcaughtN71484, "Exception")) {
                l_e := jcaughtN71484
            l_commonStrings := CommonStrings.getInstance_0()
            l_logUtil.put_4(l_commonStrings.f_EXCEPTION, RemoteErrorHighScoresSingletonFactory.getInstance_0(), l_commonStrings.f_GET_INSTANCE, l_e)
            return RemoteErrorHighScoresSingletonFactory.getInstance_0()
            } else {
                throw jcaughtN71484
            }
        }
    }
    addHighScore_1(l_newHighScore) {
        RemoteHighScoresSubmissionProcessorFactory.getInstance_0().process_3(this, this.f_abeClientInformation, l_newHighScore)
    }
    update_1(l_hashtable) {
        this.getList_0().clear_0()
        l_vector := l_hashtable.get_1(RemoteHighScoresData.getInstance_0().f_HIGH_SCORES)
        if ((l_vector != JNull)) {
            l_size := l_vector.size_0()
            l_index := 0
            jforN72825 := true
            while ((jforN72825 ? (jforN72825 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_highScoreVector := l_vector.get_1(l_index)
                l_displayName := l_highScoreVector.get_1(0)
                l_score := l_highScoreVector.get_1(1)
                l_longScore := Long.parseLong_1(l_score)
                l_highScore := HighScore().jinit_HighScore_4(JR.i32(-(1)), l_displayName, JNull, l_longScore)
                this.getList_0().add_1(l_highScore)
            }
        } else {
            l_NEXT_ELEMENT := StringMaker().jinit_StringMaker_0().append_1(CommonLabels.getInstance_0().f_NEXT).append_1("Element: ").toString_0()
            l_commonStrings := CommonStrings.getInstance_0()
            l_enumeration := l_hashtable.elements_0()
            l_nextElement := JNull
            while (this.f_enumerationUtil.hasMoreElements_1(l_enumeration)) {
                l_nextElement := this.f_enumerationUtil.nextElement_1(l_enumeration)
                this.f_logUtil.putF_3((l_NEXT_ELEMENT . JR.str(l_nextElement)), this, l_commonStrings.f_PROCESS)
            }
        }
    }
    setAscending_1(l_ascending) {
        this.f_ascending_0 := l_ascending
    }
    getAscending_0() {
        return this.f_ascending_0
    }
    getSoftwareInformation_0() {
        return this.f_softwareInformation
    }
}


