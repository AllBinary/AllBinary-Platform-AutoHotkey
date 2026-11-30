; Generated Code Do Not Modify
; package org.allbinary.game.input

class InputPersistance extends BasicPersitance {
    f_tsUtil := JNull
    f_hashtableUtil := JNull

    initFields_InputPersistance() {
        this.f_tsUtil := TsUtil.getInstance_0()
        this.f_hashtableUtil := HashtableUtil.getInstance_0()
    }
    jinit_InputPersistance_1(l_name) {
        this.jinit_BasicPersitance_1(l_name)
        this.initFields_InputPersistance()
        return this
    }
    loadAll_1(l_abeClientInformation) {
        l_recordStore := NullRecordStore.f_NULL_RECORD_STORE
        try {
            l_recordStore := RecordStore.openRecordStore_2(this.getRecordId_1(l_abeClientInformation), true)
            l_recordEnum := l_recordStore.enumerateRecords_3(NullRecordFilter.f_NULL_RECORD_FILTER, NullRecordComparator.f_NULL_RECORD_COMPARATOR, true)
            l_gameActionInputId := 0
            l_inputId := 0
            l_gameActionInput := JNull
            l_input := JNull
            l_hashtable := JNull
            l_gameKeyFactory := GameKeyMappingFactory.getInstance_0()
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_inputFactory := InputFactory.getInstance_0()
            l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory.getInstance_0()
            l_stdUtil := StdUtil.getInstance_0()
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
                    l_hashtable := l_stdUtil.createHashtable_0()
                    l_value := 0
                    while ((l_inputStream.available_0() > 0)) {
                        l_gameActionInputIdAsString := l_inputStream.readUTF_0()
                        l_value := JInteger.parseInt_1(l_gameActionInputIdAsString)
                        l_gameActionInputId := l_value
                        l_inputStream.readUTF_0()
                        l_value := JInteger.parseInt_1(l_inputStream.readUTF_0())
                        l_inputId := l_value
                        l_gameActionInput := l_gameKeyFactory.getGameKey_1(JR.i32(l_gameActionInputId))
                        l_input := l_inputFactory.getInstanceById_1(JR.i32(l_inputId))
                        if (((JR.eq(l_input, l_inputFactory.f_NO_INPUT)) || (l_gameActionInput == JNull))) {
                            l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                            if ((JR.eq(l_input, l_inputFactory.f_NO_INPUT))) {
                                l_stringBuffer.append_1(this.f_persistanceStrings.f_ERROR_LOADING_ID)
                                l_stringBuffer.appendlong_1(l_inputId)
                                l_stringBuffer.append_1(this.f_persistanceStrings.f_GAME_ACTION_INPUT)
                                l_stringBuffer.appendlong_1(l_gameActionInputId)
                                PreLogUtil.put_3(l_stringBuffer.toString_0(), this, this.f_persistanceStrings.f_LOAD_ALL)
                            }
                            if ((l_gameActionInput == JNull)) {
                                l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                                l_stringBuffer.append_1(this.f_persistanceStrings.f_ERROR_LOADING)
                                l_stringBuffer.appendlong_1(l_gameActionInputId)
                                l_stringBuffer.append_1(this.f_persistanceStrings.f_ID)
                                l_stringBuffer.appendlong_1(l_inputId)
                                PreLogUtil.put_3(l_stringBuffer.toString_0(), this, this.f_persistanceStrings.f_LOAD_ALL)
                            }
                        } else {
                        }
                        l_hashtable.put_2(l_input, l_gameActionInput)
                    }
                    this.f_valueList.add_1(l_hashtable)
                    this.f_idList.add_1(l_smallIntegerSingletonFactory.getAt_1(l_id))
                } else {
                }
            }
        } catch Any as jcaughtN72854e {
            jcaughtN72854 := JR.caught(jcaughtN72854e)
            if (JR.instanceOf(jcaughtN72854, "Exception")) {
                l_e := jcaughtN72854
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN72854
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
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            PreLogUtil.put_3(l_stringBuffer.append_1(this.f_persistanceStrings.f_SAVING).append_1(StringUtil.getInstance_0().toString_1(l_hashtable)).toString_0(), this, this.f_commonStrings.f_SAVE)
            l_recordStore := RecordStore.openRecordStore_2(this.getRecordId_1(l_abeClientInformation), true)
            l_byteArrayOutputStream := ByteArrayOutputStream().jinit_ByteArrayOutputStream_0()
            l_outputStream := DataOutputStream().jinit_DataOutputStream_1(l_byteArrayOutputStream)
            l_gameActionInput := JNull
            l_list := JNull
            l_input := JNull
            l_savedGameBytes := JNull
            l_commonSeps := CommonSeps.getInstance_0()
            l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory.getInstance_0()
            l_inputObjectArray := this.f_hashtableUtil.getKeysAsArray_1(l_hashtable)
            l_size := l_inputObjectArray.Length
            l_index := 0
            jforN76161 := true
            while ((jforN76161 ? (jforN76161 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_gameActionInput := l_inputObjectArray[l_index + 1]
                l_list := l_hashtable.get_1(l_inputObjectArray[l_index + 1])
                l_index2 := 0
                jforN76298 := true
                while ((jforN76298 ? (jforN76298 := false, true) : (l_index2++, true)) && ((l_index2 < l_list.size_0()))) {
                    l_gameActionInputIdAsString := l_smallIntegerSingletonFactory.getAt_1(l_gameActionInput.getId_0()).toString_0()
                    l_outputStream.writeUTF_1(l_gameActionInputIdAsString)
                    l_outputStream.writeUTF_1(l_commonSeps.f_EQUALS)
                    l_input := l_list.f_objectArray[l_index2 + 1]
                    l_inputIdAsString := l_smallIntegerSingletonFactory.getAt_1(l_input.getId_0()).toString_0()
                    l_outputStream.writeUTF_1(l_inputIdAsString)
                }
            }
            l_savedGameBytes := l_byteArrayOutputStream.toByteArray_0()
            l_recordStore.addRecord_3(l_savedGameBytes, 0, l_savedGameBytes.Length)
        } catch Any as jcaughtN75373e {
            jcaughtN75373 := JR.caught(jcaughtN75373e)
            if (JR.instanceOf(jcaughtN75373, "Exception")) {
                l_e := jcaughtN75373
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN75373
            }
        } finally {
            if ((l_recordStore != JNull)) {
                PreLogUtil.put_3(this.f_persistanceStrings.f_CLOSING_RECORDSTORE, this, this.f_commonStrings.f_SAVE)
                l_recordStore.closeRecordStore_0()
            }
        }
    }
}


