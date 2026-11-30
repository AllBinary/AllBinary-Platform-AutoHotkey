; Generated Code Do Not Modify
; package org.allbinary.game.configuration.persistance

class KeyValuePersistance extends BasicPersitance {
    f_tsUtil := JNull

    initFields_KeyValuePersistance() {
        this.f_tsUtil := TsUtil.getInstance_0()
    }
    jinit_KeyValuePersistance_1(l_recordId) {
        this.jinit_BasicPersitance_1(l_recordId)
        this.initFields_KeyValuePersistance()
        return this
    }
    loadAll_1(l_abeClientInformation) {
        this.loadAllSize_2(l_abeClientInformation, 1)
    }
    loadAllSize_2(l_abeClientInformation, l_size) {
        l_recordStore := NullRecordStore.f_NULL_RECORD_STORE
        try {
            l_recordStore := RecordStore.openRecordStore_2(this.getRecordId_1(l_abeClientInformation), true)
            l_recordEnum := l_recordStore.enumerateRecords_3(NullRecordFilter.f_NULL_RECORD_FILTER, NullRecordComparator.f_NULL_RECORD_COMPARATOR, true)
            l_hashtable := JNull
            l_name := JNull
            l_value := JNull
            l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory.getInstance_0()
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_recordAsBytes := JNull
            l_byteArrayInputStream := JNull
            l_inputStream := JNull
            while (l_recordEnum.hasNextElement_0()) {
                l_id := l_recordEnum.nextRecordId_0()
                l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                this.f_logUtil.putF_3(l_stringBuffer.append_1(this.f_persistanceStrings.f_LOADING_ID).appendint_1(l_id).toString_0(), this, this.f_persistanceStrings.f_LOAD_ALL)
                l_recordAsBytes := this.f_tsUtil.getRecord_2(l_recordStore, l_id)
                if ((l_recordAsBytes != JNull)) {
                    l_byteArrayInputStream := ByteArrayInputStream().jinit_ByteArrayInputStream_1(l_recordAsBytes)
                    l_inputStream := DataInputStream().jinit_DataInputStream_1(l_byteArrayInputStream)
                    l_hashtable := ABHashtable().jinit_ABHashtable_0()
                    l_index := 0
                    jforN72835 := true
                    while ((jforN72835 ? (jforN72835 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                        l_name := l_inputStream.readUTF_0()
                        l_inputStream.readUTF_0()
                        l_value := l_inputStream.readUTF_0()
                        l_hashtable.put_2(l_name, l_value)
                    }
                    this.f_valueList.add_1(l_hashtable)
                    this.f_idList.add_1(l_smallIntegerSingletonFactory.getAt_1(l_id))
                }
            }
        } catch Any as jcaughtN71863e {
            jcaughtN71863 := JR.caught(jcaughtN71863e)
            if (JR.instanceOf(jcaughtN71863, "Exception")) {
                l_e := jcaughtN71863
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71863
            }
        } finally {
            if ((l_recordStore != JNull)) {
                PreLogUtil.put_3(this.f_persistanceStrings.f_CLOSING_RECORDSTORE, this, this.f_persistanceStrings.f_LOAD_ALL)
                l_recordStore.closeRecordStore_0()
            }
        }
    }
    save_2(l_abeClientInformation, l_hashtable) {
        l_recordStore := NullRecordStore.f_NULL_RECORD_STORE
        try {
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_persistanceStrings.f_SAVING).append_1(StringUtil.getInstance_0().toString_1(l_hashtable)).toString_0(), this, this.f_commonStrings.f_SAVE)
            l_recordStore := RecordStore.openRecordStore_2(this.getRecordId_1(l_abeClientInformation), true)
            l_byteArrayOutputStream := ByteArrayOutputStream().jinit_ByteArrayOutputStream_0()
            l_outputStream := DataOutputStream().jinit_DataOutputStream_1(l_byteArrayOutputStream)
            l_value := JNull
            l_commonSeps := CommonSeps.getInstance_0()
            l_objectArray := HashtableUtil.getInstance_0().getKeysAsArray_1(l_hashtable)
            l_anyType := JNull
            l_size := l_objectArray.Length
            l_index := 0
            jforN73968 := true
            while ((jforN73968 ? (jforN73968 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_outputStream.writeUTF_1(l_objectArray[l_index + 1])
                l_outputStream.writeUTF_1(l_commonSeps.f_EQUALS)
                l_anyType := l_objectArray[l_index + 1]
                l_value := l_hashtable.get_1(l_anyType)
                l_outputStream.writeUTF_1(l_value)
            }
            l_tsUtil := TsUtil.getInstance_0()
            l_savedGameBytes := l_tsUtil.getByteArray_1(l_byteArrayOutputStream.toString_0())
            l_recordStore.addRecord_3(l_savedGameBytes, 0, l_savedGameBytes.Length)
        } catch Any as jcaughtN73309e {
            jcaughtN73309 := JR.caught(jcaughtN73309e)
            if (JR.instanceOf(jcaughtN73309, "Exception")) {
                l_e := jcaughtN73309
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN73309
            }
        } finally {
            if ((l_recordStore != JNull)) {
                PreLogUtil.put_3(this.f_persistanceStrings.f_CLOSING_RECORDSTORE, this, this.f_commonStrings.f_SAVE)
                l_recordStore.closeRecordStore_0()
            }
        }
    }
    get_1(l_index) {
        l_hashtable := this.f_valueList.f_objectArray[l_index + 1]
        return l_hashtable
    }
}


