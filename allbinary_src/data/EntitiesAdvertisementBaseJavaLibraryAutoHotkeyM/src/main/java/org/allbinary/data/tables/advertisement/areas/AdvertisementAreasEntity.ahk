; Generated Code Do Not Modify
; package org.allbinary.data.tables.advertisement.areas

class AdvertisementAreasEntity extends AbSqlBean {
    static jinterfaces := " AdvertisementAreasEntityInterface "
    f_logUtil := JNull
    f_tableName := JNull

    initFields_AdvertisementAreasEntity() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_tableName := "advertisements"
    }
    jinit_AdvertisementAreasEntity_0() {
        this.jinit_AbSqlBean_1(UserDbInitInfo().jinit_UserDbInitInfo_0())
        this.initFields_AdvertisementAreasEntity()
        this.setTableName_1(this.f_tableName)
        return this
    }
    delete_1(l_value) {
        try {
            super.deleteWhere_2(EntryData.getInstance_0().f_ID, l_value)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_commonStrings.f_delete)
            }
        } catch Any as jcaughtN73345e {
            jcaughtN73345 := JR.caught(jcaughtN73345e)
            if (JR.instanceOf(jcaughtN73345, "Exception")) {
                l_e := jcaughtN73345
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_commonStrings.f_delete, l_e)
            }
            } else {
                throw jcaughtN73345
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
        jforN73993 := true
        while ((jforN73993 ? (jforN73993 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_hashMap := l_hashMapVector.get_1(l_index)
            if ((l_hashMap != JNull)) {
                l_vector.add_1(AdvertisementArea().jinit_AdvertisementArea_1(l_hashMap))
            }
        }
        return l_vector
    }
    get_2(l_storeName, l_advertisementAreaName) {
        l_keysAndValues := StdUtil.getInstance_0().createHashMap_0()
        l_keysAndValues.put_2(StoreFrontData.getInstance_0().f_NAME, l_storeName)
        l_keysAndValues.put_2(AdvertisementAreaData.getInstance_0().f_NAME, l_advertisementAreaName)
        l_hashMap := super.getRow_1(l_keysAndValues)
        if ((l_hashMap != JNull)) {
            return AdvertisementArea().jinit_AdvertisementArea_1(l_hashMap)
        } else {
            return JNull
        }
    }
    createTableStatement_0() {
        l_advertisementAreaData := AdvertisementAreaData.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_CREATE_TABLE)
        l_stringBuffer.append_1(this.getTableName_0())
        l_stringBuffer.append_1(this.f_sqlStrings.f_START)
        l_stringBuffer.append_1(l_advertisementAreaData.f_NAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(StoreFrontData.getInstance_0().f_NAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_advertisementAreaData.f_DESCRIPTION).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_advertisementAreaData.f_CONSTRAINTS).append_1(this.f_sqlTypeStrings.f_BLOB_NOT_NULL).append_1(AdvertisementCampaignData.getInstance_0().f_NAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(EntryData.getInstance_0().f_TIMECREATED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(EntryData.getInstance_0().f_LASTMODIFIED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.f_sqlStrings.f_PRIMARY_KEY).append_1(l_advertisementAreaData.f_NAME).append_1(this.f_sqlStrings.f_END)
        return l_stringBuffer.toString_0()
    }
    createTable_0() {
        l_returnStr := super.createTable_1(this.createTableStatement_0())
        return l_returnStr
    }
    update_1(l_updatedValues) {
        super.updateWhere_3(AdvertisementAreaData.getInstance_0().f_NAME, l_updatedValues.get_1(AdvertisementAreaData.getInstance_0().f_NAME), l_updatedValues)
    }
    dropTable_0() {
        return super.dropTable_0()
    }
    insert_1(l_values) {
        super.insert_1(l_values)
    }
}


