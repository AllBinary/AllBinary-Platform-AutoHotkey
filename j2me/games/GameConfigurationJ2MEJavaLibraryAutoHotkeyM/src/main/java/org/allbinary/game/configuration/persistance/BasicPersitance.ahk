; Generated Code Do Not Modify
; package org.allbinary.game.configuration.persistance

class BasicPersitance extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_persistanceStrings := JNull
    f_platformRecordIdUtil := JNull
    f_recordId := JNull
    f_valueList := JNull
    f_idList := JNull

    initFields_BasicPersitance() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_persistanceStrings := PersistanceStrings.getInstance_0()
        this.f_platformRecordIdUtil := PlatformRecordIdUtil.getInstance_0()
        this.f_valueList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_idList := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_BasicPersitance_1(l_recordId) {
        this.jinit_JObject_0()
        this.initFields_BasicPersitance()
        this.f_recordId := l_recordId
        return this
    }
    deleteRecoreStore_1(l_abeClientInformation) {
        RecordStore.deleteRecordStore_1(this.getRecordId_1(l_abeClientInformation))
    }
    deleteAll_1(l_abeClientInformation) {
        l_size := this.f_idList.size_0()
        l_index := 0
        jforN69515 := true
        while ((jforN69515 ? (jforN69515 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_integer := this.f_idList.f_objectArray[l_index + 1]
            this.delete_2(l_abeClientInformation, l_integer.intValue_0())
        }
        this.clear_0()
    }
    delete_2(l_abeClientInformation, l_deleteId) {
        l_recordStore := NullRecordStore.f_NULL_RECORD_STORE
        try {
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_persistanceStrings.f_DELETING_WITH_ID).appendint_1(l_deleteId).toString_0(), this, this.f_commonStrings.f_delete_0)
            l_recordStore := RecordStore.openRecordStore_2(this.getRecordId_1(l_abeClientInformation), true)
            l_recordStore.deleteRecord_1(l_deleteId)
        } catch Any as jcaughtN69827e {
            jcaughtN69827 := JR.caught(jcaughtN69827e)
            if (JR.instanceOf(jcaughtN69827, "Exception")) {
                l_e := jcaughtN69827
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69827
            }
        } finally {
            if ((l_recordStore != JNull)) {
                PreLogUtil.put_3(this.f_persistanceStrings.f_CLOSING_RECORDSTORE, this, this.f_commonStrings.f_delete_0)
                l_recordStore.closeRecordStore_0()
            }
        }
    }
    getRecordId_1(l_abeClientInformation) {
        return this.f_platformRecordIdUtil.getRecordId_2(l_abeClientInformation, this.f_recordId)
    }
    getList_0() {
        return this.f_valueList
    }
    getIds_0() {
        return this.f_idList
    }
    clear_0() {
        this.f_valueList.clear_0()
        this.f_idList.clear_0()
    }
}


