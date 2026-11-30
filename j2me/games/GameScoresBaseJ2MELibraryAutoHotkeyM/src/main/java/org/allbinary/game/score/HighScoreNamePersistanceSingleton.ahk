; Generated Code Do Not Modify
; package org.allbinary.game.score

class HighScoreNamePersistanceSingleton extends JObject {
    f_logUtil := JNull
    f_tsUtil := JNull
    f_commonStrings := JNull
    f_platformRecordIdUtil := JNull
    f_RECORD_ID := JNull
    f_name := JNull
    f_nameBasicArrayList := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "HighScoreNamePersistanceSingleton")
            return
        HighScoreNamePersistanceSingleton.f_SINGLETON := HighScoreNamePersistanceSingleton().jinit_HighScoreNamePersistanceSingleton_0()
    }

    initFields_HighScoreNamePersistanceSingleton() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_tsUtil := TsUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_platformRecordIdUtil := PlatformRecordIdUtil.getInstance_0()
        this.f_RECORD_ID := "_SN"
        this.f_name := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_nameBasicArrayList := BasicArrayListD().jinit_BasicArrayListD_0()
    }

    jinit_HighScoreNamePersistanceSingleton_0() {
        this.jinit_JObject_0()
        this.initFields_HighScoreNamePersistanceSingleton()
        return this
    }
    static getInstance_0() {
        return HighScoreNamePersistanceSingleton.f_SINGLETON
    }
    clear_0() {
        this.f_name := StringUtil.getInstance_0().f_EMPTY_STRING
    }
    deleteAll_2(l_abeClientInformation, l_gameInfo) {
        l_size := this.f_nameBasicArrayList.size_0()
        l_index := 0
        jforN72799 := true
        while ((jforN72799 ? (jforN72799 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_integer := this.f_nameBasicArrayList.f_objectArray[l_index + 1]
            this.delete_3(l_abeClientInformation, l_gameInfo, l_integer.intValue_0())
        }
        this.clear_0()
    }
    getRecordId_1(l_abeClientInformation) {
        return this.f_platformRecordIdUtil.getRecordId_2(l_abeClientInformation, this.f_RECORD_ID)
    }
    delete_3(l_abeClientInformation, l_gameInfo, l_deleteId) {
        l_recordStore := NullRecordStore.f_NULL_RECORD_STORE
        try {
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Deleting: ").appendint_1(l_deleteId).toString_0(), this, this.f_commonStrings.f_delete_0)
            l_recordStore := RecordStore.openRecordStore_2(this.getRecordId_1(l_abeClientInformation), true)
            l_recordStore.deleteRecord_1(l_deleteId)
        } catch Any as jcaughtN73249e {
            jcaughtN73249 := JR.caught(jcaughtN73249e)
            if (JR.instanceOf(jcaughtN73249, "Exception")) {
                l_e := jcaughtN73249
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN73249
            }
        } finally {
            if ((l_recordStore != JNull)) {
                PreLogUtil.put_3("Closing RecordStore", this, this.f_commonStrings.f_delete_0)
                l_recordStore.closeRecordStore_0()
            }
        }
    }
    getIds_0() {
        return this.f_nameBasicArrayList
    }
    load_2(l_abeClientInformation, l_gameInfo) {
        l_recordStore := NullRecordStore.f_NULL_RECORD_STORE
        try {
            if ((JR.eq(this.f_name, StringUtil.getInstance_0().f_EMPTY_STRING))) {
                l_LOADING_ID := "Loading id: "
                l_recordStore := RecordStore.openRecordStore_2(this.getRecordId_1(l_abeClientInformation), true)
                l_recordEnum := l_recordStore.enumerateRecords_3(NullRecordFilter.f_NULL_RECORD_FILTER, NullRecordComparator.f_NULL_RECORD_COMPARATOR, true)
                l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory.getInstance_0()
                l_recordAsBytes := JNull
                l_byteArrayInputStream := JNull
                l_inputStream := JNull
                while (l_recordEnum.hasNextElement_0()) {
                    l_id := l_recordEnum.nextRecordId_0()
                    this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_LOADING_ID).appendint_1(l_id).toString_0(), this, this.f_commonStrings.f_LOAD)
                    l_recordAsBytes := this.f_tsUtil.getRecord_2(l_recordStore, l_id)
                    l_byteArrayInputStream := ByteArrayInputStream().jinit_ByteArrayInputStream_1(l_recordAsBytes)
                    l_inputStream := DataInputStream().jinit_DataInputStream_1(l_byteArrayInputStream)
                    while ((l_inputStream.available_0() > 0)) {
                        this.f_name := l_inputStream.readUTF_0()
                    }
                    this.f_nameBasicArrayList.add_1(l_smallIntegerSingletonFactory.getAt_1(l_id))
                }
            }
        } catch Any as jcaughtN73798e {
            jcaughtN73798 := JR.caught(jcaughtN73798e)
            if (JR.instanceOf(jcaughtN73798, "Exception")) {
                l_e := jcaughtN73798
            this.save_3(l_abeClientInformation, l_gameInfo, this.f_name)
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_commonStrings.f_EXCEPTION_LABEL).append_1(ExceptionUtil.getInstance_0().getStackTrace_1(l_e)).toString_0(), this, this.f_commonStrings.f_LOAD)
            } else {
                throw jcaughtN73798
            }
        } finally {
            try {
                if ((l_recordStore != JNull)) {
                    PreLogUtil.put_3("Closing RecordStore", this, this.f_commonStrings.f_LOAD)
                    l_recordStore.closeRecordStore_0()
                }
            } catch Any as jcaughtN73806e {
                jcaughtN73806 := JR.caught(jcaughtN73806e)
                if (JR.instanceOf(jcaughtN73806, "RecordStoreException")) {
                    l_e := jcaughtN73806
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_LOAD, l_e)
                } else {
                    throw jcaughtN73806
                }
            }
        }
        return this.f_name
    }
    save_3(l_abeClientInformation, l_gameInfo, l_name) {
        l_recordStore := NullRecordStore.f_NULL_RECORD_STORE
        try {
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Saving: ").append_1(l_name).toString_0(), this, this.f_commonStrings.f_SAVE)
            l_recordStore := RecordStore.openRecordStore_2(this.getRecordId_1(l_abeClientInformation), true)
            l_byteArrayOutputStream := ByteArrayOutputStream().jinit_ByteArrayOutputStream_0()
            l_outputStream := DataOutputStream().jinit_DataOutputStream_1(l_byteArrayOutputStream)
            l_outputStream.writeUTF_1(l_name)
            l_savedGameBytes := l_byteArrayOutputStream.toByteArray_0()
            l_recordStore.addRecord_3(l_savedGameBytes, 0, l_savedGameBytes.Length)
            this.f_name := l_name
        } catch Any as jcaughtN75208e {
            jcaughtN75208 := JR.caught(jcaughtN75208e)
            if (JR.instanceOf(jcaughtN75208, "Exception")) {
                l_e := jcaughtN75208
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_SAVE, l_e)
            } else {
                throw jcaughtN75208
            }
        } finally {
            try {
                if ((l_recordStore != JNull)) {
                    PreLogUtil.put_3("Closing RecordStore", this, this.f_commonStrings.f_SAVE)
                    l_recordStore.closeRecordStore_0()
                }
            } catch Any as jcaughtN75216e {
                jcaughtN75216 := JR.caught(jcaughtN75216e)
                if (JR.instanceOf(jcaughtN75216, "RecordStoreException")) {
                    l_e := jcaughtN75216
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_SAVE, l_e)
                } else {
                    throw jcaughtN75216
                }
            }
        }
    }
}


