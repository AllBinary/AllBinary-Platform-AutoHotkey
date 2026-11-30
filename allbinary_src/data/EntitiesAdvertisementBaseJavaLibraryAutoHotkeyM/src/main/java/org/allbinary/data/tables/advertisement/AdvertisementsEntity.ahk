; Generated Code Do Not Modify
; package org.allbinary.data.tables.advertisement

class AdvertisementsEntity extends AbSqlBean {
    static jinterfaces := " AdvertisementsEntityInterface "
    f_logUtil := JNull
    f_tableName := JNull
    f__INDEX := JNull

    initFields_AdvertisementsEntity() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_tableName := "advertisements"
        this.f__INDEX := "_index"
    }
    jinit_AdvertisementsEntity_0() {
        this.jinit_AbSqlBean_1(UserDbInitInfo().jinit_UserDbInitInfo_0())
        this.initFields_AdvertisementsEntity()
        this.setTableName_1(this.f_tableName)
        return this
    }
    delete_1(l_value) {
        try {
            super.deleteWhere_2(EntryData.getInstance_0().f_ID, l_value)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_commonStrings.f_delete)
            }
        } catch Any as jcaughtN73470e {
            jcaughtN73470 := JR.caught(jcaughtN73470e)
            if (JR.instanceOf(jcaughtN73470, "Exception")) {
                l_e := jcaughtN73470
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_commonStrings.f_delete, l_e)
            }
            } else {
                throw jcaughtN73470
            }
        }
    }
    get_1(l_storeName) {
        l_keysAndValues := StdUtil.getInstance_0().createHashMap_0()
        l_keysAndValues.put_2(StoreFrontData.getInstance_0().f_NAME, l_storeName)
        l_hashMapVector := super.getRows_1(l_keysAndValues)
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_size := l_hashMapVector.size_0()
        l_index := 0
        jforN74118 := true
        while ((jforN74118 ? (jforN74118 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_hashMap := l_hashMapVector.get_1(l_index)
        }
        return l_vector
    }
    get_2(l_storeName, l_advertismentName) {
        l_keysAndValues := StdUtil.getInstance_0().createHashMap_0()
        l_keysAndValues.put_2(StoreFrontData.getInstance_0().f_NAME, l_storeName)
        l_keysAndValues.put_2(AdvertisementData.getInstance_0().f_NAME, l_advertismentName)
        l_hashMap := super.getRow_1(l_keysAndValues)
        return JNull
    }
    createTableStatement_0() {
        l_advertisementData := AdvertisementData.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_CREATE_TABLE)
        l_stringBuffer.append_1(this.getTableName_0()).append_1(this.f_sqlStrings.f_START).append_1(l_advertisementData.f_NAME).append_1(this.f__INDEX).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(l_advertisementData.f_NAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(StoreFrontData.getInstance_0().f_NAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_advertisementData.f_DESCRIPTION).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(DynamicObjectData.f_NAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(EntryData.getInstance_0().f_TIMECREATED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(EntryData.getInstance_0().f_LASTMODIFIED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.f_sqlStrings.f_PRIMARY_KEY).append_1(l_advertisementData.f_NAME).append_1(this.f_sqlStrings.f_END)
        return l_stringBuffer.toString_0()
    }
    createTable_0() {
        l_returnStr := super.createTable_1(this.createTableStatement_0())
        return l_returnStr
    }
    update_1(l_updatedValues) {
        super.updateWhere_3(EntryData.getInstance_0().f_ID, l_updatedValues.get_1(EntryData.getInstance_0().f_ID), l_updatedValues)
    }
    dropTable_0() {
        return super.dropTable_0()
    }
    insert_1(l_values) {
        super.insert_1(l_values)
    }
}


