; Generated Code Do Not Modify
; package org.allbinary.game.input

class InputPersistance extends BasicPersitance {
    f_hashtableUtil := JNull

    initFields_InputPersistance() {
        this.f_hashtableUtil := HashtableUtil.getInstance_0()
    }
    jinit_InputPersistance_1(l_name) {
        this.jinit_BasicPersitance_1(l_name)
        this.initFields_InputPersistance()
        return this
    }
    loadAll_1(l_abeClientInformation) {
        l_recordStore := RecordStore.openRecordStore_2(this.getRecordId_1(l_abeClientInformation), true)
        l_recordEnum := l_recordStore.enumerateRecords_3(NullRecordFilter.f_NULL_RECORD_FILTER, NullRecordComparator.f_NULL_RECORD_COMPARATOR, true)
        l_hashtable := JNull
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory.getInstance_0()
        l_id := 0
        while (l_recordEnum.hasNextElement_0()) {
            l_id := l_recordEnum.nextRecordId_0()
            l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
            this.f_logUtil.putF_3(l_stringBuffer.append_1(this.f_persistanceStrings.f_LOADING_ID).appendint_1(l_id).toString_0(), this, this.f_persistanceStrings.f_LOAD_ALL)
            l_hashtable := StdUtil.getInstance_0().createHashtable_0()
            this.f_valueList.add_1(l_hashtable)
            this.f_idList.add_1(l_smallIntegerSingletonFactory.getAt_1(l_id))
        }
        l_recordStore.closeRecordStore_0()
    }
    save_2(l_abeClientInformation, l_hashtable) {
        PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(this.f_persistanceStrings.f_NOT_SAVING).append_1(StringUtil.getInstance_0().toString_1(l_hashtable)).toString_0(), this, this.f_commonStrings.f_SAVE)
        l_recordStore := RecordStore.openRecordStore_2(this.getRecordId_1(l_abeClientInformation), true)
        l_gameActionInput := JNull
        l_list := JNull
        l_input := JNull
        l_inputObjectArray := this.f_hashtableUtil.getKeysAsArray_1(l_hashtable)
        l_size := l_inputObjectArray.Length
        l_index := 0
        jforN71301 := true
        while ((jforN71301 ? (jforN71301 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_gameActionInput := l_inputObjectArray[l_index + 1]
            l_list := l_hashtable.get_1(l_inputObjectArray[l_index + 1])
            l_index2 := 0
            jforN71426 := true
            while ((jforN71426 ? (jforN71426 := false, true) : (l_index2++, true)) && ((l_index2 < l_list.size_0()))) {
                l_input := l_list.get_1(l_index2)
            }
        }
        l_recordStore.closeRecordStore_0()
    }
}


