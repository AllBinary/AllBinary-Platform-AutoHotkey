; Generated Code Do Not Modify
; package org.allbinary.game.score

class RecordStoreHighScores extends HighScores {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_platformRecordIdUtil := JNull
    f_tsUtil := JNull
    f_RECORD_ID := JNull
    f_MAXHIGHSCORES := 0
    f_gameInfo := JNull
    f_abeClientInformation := JNull
    f_recordComparatorInterface := JNull
    static f_hashTable := JNull

    static __New() {
        if (this.Prototype.__Class != "RecordStoreHighScores")
            return
        RecordStoreHighScores.f_hashTable := StdUtil.getInstance_0().createHashtable_0()
    }

    initFields_RecordStoreHighScores() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_platformRecordIdUtil := PlatformRecordIdUtil.getInstance_0()
        this.f_tsUtil := TsUtil.getInstance_0()
        this.f_RECORD_ID := "_HS"
        this.f_MAXHIGHSCORES := 100
    }
    jinit_RecordStoreHighScores_6(l_abeClientInformation, l_gameInfo, l_name, l_heading, l_columnTwoHeading, l_recordComparatorInterface) {
        this.jinit_HighScores_3(l_name, l_heading, l_columnTwoHeading)
        this.initFields_RecordStoreHighScores()
        this.f_abeClientInformation := l_abeClientInformation
        this.f_gameInfo := l_gameInfo
        this.f_recordComparatorInterface := l_recordComparatorInterface
        this.load_0()
        return this
    }
    static getInstance_6(l_abeClientInformation, l_gameInfo, l_highScoreName, l_heading, l_columnTwoHeading, l_recordComparatorInterface) {
        l_highScoresCanBeNull := RecordStoreHighScores.f_hashTable.get_1(l_highScoreName)
        if ((l_highScoresCanBeNull == JNull)) {
            l_highScores := RecordStoreHighScores().jinit_RecordStoreHighScores_6(l_abeClientInformation, l_gameInfo, l_highScoreName, l_heading, l_columnTwoHeading, l_recordComparatorInterface)
            RecordStoreHighScores.f_hashTable.put_2(l_highScores.getName_0(), l_highScores)
            return l_highScores
        }
        return l_highScoresCanBeNull
    }
    getRecordId_1(l_abeClientInformation) {
        return this.f_platformRecordIdUtil.getRecordId_2(l_abeClientInformation, StringMaker().jinit_StringMaker_0().append_1(CommonSeps.getInstance_0().f_UNDERSCORE).append_1(this.getName_0()).append_1(this.f_RECORD_ID).toString_0())
    }
    addHighScore_1(l_newHighScore) {
        l_recordStore := NullRecordStore.f_NULL_RECORD_STORE
        try {
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Adding HighScore: ").appendlong_1(l_newHighScore.getScore_0()).toString_0(), this, this.f_commonStrings.f_ADD)
            if (this.isTooManyHighScores_0()) {
                this.f_logUtil.putF_3("Removing Lowest Score", this, this.f_commonStrings.f_ADD)
                this.removeLowestHighScore_0()
            }
            l_recordStore := RecordStore.openRecordStore_2(this.getRecordId_1(this.f_abeClientInformation), true)
            l_highScoreBytes := l_newHighScore.getAsBytes_0()
            l_recordId := l_recordStore.addRecord_3(l_highScoreBytes, 0, l_highScoreBytes.Length)
            this.load_0()
        } catch Any as jcaughtN74213e {
            jcaughtN74213 := JR.caught(jcaughtN74213e)
            if (JR.instanceOf(jcaughtN74213, "RecordStoreException")) {
                l_e := jcaughtN74213
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_ADD, l_e)
            } else if (JR.instanceOf(jcaughtN74213, "IOException")) {
                l_e := jcaughtN74213
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_ADD, l_e)
            } else if (JR.instanceOf(jcaughtN74213, "Exception")) {
                l_e := jcaughtN74213
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_ADD, l_e)
            } else {
                throw jcaughtN74213
            }
        } finally {
            try {
                if ((l_recordStore != JNull)) {
                    PreLogUtil.put_3("Closing RecordStore", this, this.f_commonStrings.f_ADD)
                    l_recordStore.closeRecordStore_0()
                }
            } catch Any as jcaughtN74221e {
                jcaughtN74221 := JR.caught(jcaughtN74221e)
                if (JR.instanceOf(jcaughtN74221, "RecordStoreException")) {
                    l_e := jcaughtN74221
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_ADD, l_e)
                } else {
                    throw jcaughtN74221
                }
            }
        }
    }
    removeLowestHighScore_0() {
        l_recordStore := NullRecordStore.f_NULL_RECORD_STORE
        try {
            l_recordStore := RecordStore.openRecordStore_2(this.getRecordId_1(this.f_abeClientInformation), true)
            l_recordEnum := l_recordStore.enumerateRecords_3(NullRecordFilter.f_NULL_RECORD_FILTER, NullRecordComparator.f_NULL_RECORD_COMPARATOR, true)
            l_scoreComparator := (this.f_recordComparatorInterface)
            l_bestHighScore := HighScore().jinit_HighScore_4(JR.i32(-(1)), "none", GameInfo.f_NONE, l_scoreComparator.getBestScore_0())
            l_recordAsBytes := JNull
            l_byteArrayInputStream := JNull
            l_inputStream := JNull
            while (l_recordEnum.hasNextElement_0()) {
                l_id := l_recordEnum.nextRecordId_0()
                l_recordAsBytes := this.f_tsUtil.getRecord_2(l_recordStore, l_id)
                if ((l_recordAsBytes != JNull)) {
                    l_byteArrayInputStream := ByteArrayInputStream().jinit_ByteArrayInputStream_1(l_recordAsBytes)
                    l_inputStream := DataInputStream().jinit_DataInputStream_1(l_byteArrayInputStream)
                    l_name := l_inputStream.readUTF_0()
                    l_nextScore := l_inputStream.readLong_0()
                    l_nextCurrentHighScore := HighScore().jinit_HighScore_4(l_id, l_name, GameInfo.f_NONE, l_nextScore)
                    if ((this.f_recordComparatorInterface.compare_2(l_nextCurrentHighScore.getAsBytes_0(), l_bestHighScore.getAsBytes_0()) == RecordComparator.f_FOLLOWS)) {
                        l_bestHighScore := l_nextCurrentHighScore
                    }
                }
            }
            if ((l_bestHighScore.getId_0() != JR.i32(-(1)))) {
                this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Removing Lowest HighScore: ").appendlong_1(l_bestHighScore.getScore_0()).toString_0(), this, this.f_commonStrings.f_LOAD)
                l_recordStore.deleteRecord_1(l_bestHighScore.getId_0())
            }
        } catch Any as jcaughtN75296e {
            jcaughtN75296 := JR.caught(jcaughtN75296e)
            if (JR.instanceOf(jcaughtN75296, "RecordStoreException")) {
                l_e := jcaughtN75296
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "removeLowestHighScore", l_e)
            } else if (JR.instanceOf(jcaughtN75296, "Exception")) {
                l_e := jcaughtN75296
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "removeLowestHighScore", l_e)
            } else {
                throw jcaughtN75296
            }
        } finally {
            try {
                if ((l_recordStore != JNull)) {
                    PreLogUtil.put_3("Closing RecordStore", this, "removeLowestHighScore")
                    l_recordStore.closeRecordStore_0()
                }
            } catch Any as jcaughtN75304e {
                jcaughtN75304 := JR.caught(jcaughtN75304e)
                if (JR.instanceOf(jcaughtN75304, "RecordStoreException")) {
                    l_e := jcaughtN75304
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "removeLowestHighScore", l_e)
                } else {
                    throw jcaughtN75304
                }
            }
        }
    }
    load_0() {
        l_recordStore := NullRecordStore.f_NULL_RECORD_STORE
        try {
            l_recordStore := RecordStore.openRecordStore_2(this.getRecordId_1(this.f_abeClientInformation), true)
            this.setList_1(BasicArrayListD().jinit_BasicArrayListD_0())
            l_recordEnum := l_recordStore.enumerateRecords_3(NullRecordFilter.f_NULL_RECORD_FILTER, NullRecordComparator.f_NULL_RECORD_COMPARATOR, true)
            l_recordAsBytes := JNull
            l_byteArrayInputStream := JNull
            l_inputStream := JNull
            while (l_recordEnum.hasNextElement_0()) {
                l_id := l_recordEnum.nextRecordId_0()
                l_recordAsBytes := this.f_tsUtil.getRecord_2(l_recordStore, l_id)
                if ((l_recordAsBytes != JNull)) {
                    l_byteArrayInputStream := ByteArrayInputStream().jinit_ByteArrayInputStream_1(l_recordAsBytes)
                    l_inputStream := DataInputStream().jinit_DataInputStream_1(l_byteArrayInputStream)
                    try {
                        l_name := l_inputStream.readUTF_0()
                        l_score := l_inputStream.readLong_0()
                        l_newHighScore := HighScore().jinit_HighScore_4(l_id, l_name, GameInfo.f_NONE, l_score)
                        l_list := this.getList_0()
                        l_size := l_list.size_0()
                        l_lastIndex := l_size
                        l_index := 0
                        jforN77891 := true
                        while ((jforN77891 ? (jforN77891 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                            l_highScore := l_list.f_objectArray[l_index + 1]
                            if ((this.f_recordComparatorInterface.compare_2(l_newHighScore.getAsBytes_0(), l_highScore.getAsBytes_0()) == RecordComparator.f_PRECEDES)) {
                                l_lastIndex := l_index
                                break
                            }
                        }
                        l_list.addAt_2(l_lastIndex, l_newHighScore)
                    } catch Any as jcaughtN77579e {
                        jcaughtN77579 := JR.caught(jcaughtN77579e)
                        if (JR.instanceOf(jcaughtN77579, "EOFException")) {
                            l_e := jcaughtN77579
                        this.f_logUtil.put_4("EOF", this, this.f_commonStrings.f_LOAD, l_e)
                        throw JR.throwable(l_e)
                        } else {
                            throw jcaughtN77579
                        }
                    }
                }
            }
        } catch Any as jcaughtN76860e {
            jcaughtN76860 := JR.caught(jcaughtN76860e)
            if (JR.instanceOf(jcaughtN76860, "RecordStoreNotFoundException")) {
                l_e := jcaughtN76860
            this.f_logUtil.put_4("No High Scores", this, this.f_commonStrings.f_LOAD, l_e)
            } else if (JR.instanceOf(jcaughtN76860, "RecordStoreException")) {
                l_e := jcaughtN76860
            this.f_logUtil.put_4(this.f_commonStrings.f_UNKNOWN, this, this.f_commonStrings.f_LOAD, l_e)
            } else if (JR.instanceOf(jcaughtN76860, "IOException")) {
                l_e := jcaughtN76860
            this.f_logUtil.put_4(this.f_commonStrings.f_UNKNOWN, this, this.f_commonStrings.f_LOAD, l_e)
            } else if (JR.instanceOf(jcaughtN76860, "Exception")) {
                l_e := jcaughtN76860
            this.f_logUtil.put_4(this.f_commonStrings.f_UNKNOWN, this, this.f_commonStrings.f_LOAD, l_e)
            } else {
                throw jcaughtN76860
            }
        } finally {
            try {
                if ((l_recordStore != JNull)) {
                    PreLogUtil.put_3("Closing RecordStore", this, this.f_commonStrings.f_LOAD)
                    l_recordStore.closeRecordStore_0()
                }
            } catch Any as jcaughtN76868e {
                jcaughtN76868 := JR.caught(jcaughtN76868e)
                if (JR.instanceOf(jcaughtN76868, "RecordStoreException")) {
                    l_e := jcaughtN76868
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_LOAD, l_e)
                } else {
                    throw jcaughtN76868
                }
            }
        }
    }
    isTooManyHighScores_0() {
        if (((this.getList_0() != JNull) && (this.getList_0().size_0() < this.f_MAXHIGHSCORES))) {
            return false
        } else {
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("HighScores RecordStore Max Reached: ").appendint_1(this.f_MAXHIGHSCORES).toString_0(), this, "isTooManyHighScores")
            return true
        }
    }
    isBestScore_1(l_newHighScore) {
        try {
            if ((!this.isTooManyHighScores_0())) {
                this.f_logUtil.putF_3("Slot Available for a High Score", this, "isBestScore")
                return true
            } else {
                l_list := this.getList_0()
                l_size := l_list.size_0()
                l_index := 0
                jforN79116 := true
                while ((jforN79116 ? (jforN79116 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                    l_highScore := l_list.f_objectArray[l_index + 1]
                    if ((this.f_recordComparatorInterface.compare_2(l_newHighScore.getAsBytes_0(), l_highScore.getAsBytes_0()) == RecordComparator.f_FOLLOWS)) {
                        this.f_logUtil.putF_3("Obtained a High Score", this, "isBestScore")
                        return true
                    }
                }
            }
            this.f_logUtil.putF_3("Not a High Score", this, "isBestScore")
            return false
        } catch Any as jcaughtN78989e {
            jcaughtN78989 := JR.caught(jcaughtN78989e)
            if (JR.instanceOf(jcaughtN78989, "Exception")) {
                l_e := jcaughtN78989
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_ADD, l_e)
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN78989
            }
        }
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(super.toString_0())
        l_list := this.getList_0()
        l_size := l_list.size_0()
        l_index := 0
        jforN79868 := true
        while ((jforN79868 ? (jforN79868 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_highScore := l_list.f_objectArray[l_index + 1]
            l_stringBuffer.append_1(l_highScore.getScoreString_0())
            l_stringBuffer.append_1(CommonSeps.getInstance_0().f_COMMA_SEP)
        }
        return l_stringBuffer.toString_0()
    }
}


