; Generated Code Do Not Modify
; package org.allbinary.data.tables.advertisement.campaign.internal

class AdvertisementCampaignInternalEntity extends AbSqlBean {
    static jinterfaces := " AdvertisementCampaignInternalEntityInterface "
    f_logUtil := JNull
    f_tableName := JNull

    initFields_AdvertisementCampaignInternalEntity() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_tableName := "adCampaignInternal"
    }
    jinit_AdvertisementCampaignInternalEntity_0() {
        this.jinit_AbSqlBean_1(UserDbInitInfo().jinit_UserDbInitInfo_0())
        this.initFields_AdvertisementCampaignInternalEntity()
        this.setTableName_1(this.f_tableName)
        return this
    }
    delete_1(l_value) {
        try {
            super.deleteWhere_2(StoreFrontData.getInstance_0().f_NAME, l_value)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_commonStrings.f_delete)
            }
        } catch Any as jcaughtN73637e {
            jcaughtN73637 := JR.caught(jcaughtN73637e)
            if (JR.instanceOf(jcaughtN73637, "Exception")) {
                l_e := jcaughtN73637
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_commonStrings.f_delete, l_e)
            }
            } else {
                throw jcaughtN73637
            }
        }
    }
    getCampaignsInStore_1(l_storeName) {
        l_keysAndValues := StdUtil.getInstance_0().createHashMap_0()
        l_keysAndValues.put_2(StoreFrontData.getInstance_0().f_NAME, l_storeName)
        l_hashMapVector := super.getRows_1(l_keysAndValues)
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_size := l_hashMapVector.size_0()
        l_index := 0
        jforN74285 := true
        while ((jforN74285 ? (jforN74285 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_hashMap := l_hashMapVector.get_1(l_index)
            if ((l_hashMap != JNull)) {
                l_vector.add_1(AdvertisementCampaign().jinit_AdvertisementCampaign_1(l_hashMap))
            }
        }
        return AdvertisementCampaigns().jinit_AdvertisementCampaigns_1(l_vector)
    }
    get_2(l_storeName, l_name) {
        l_keysAndValues := StdUtil.getInstance_0().createHashMap_0()
        l_keysAndValues.put_2(StoreFrontData.getInstance_0().f_NAME, l_storeName)
        l_keysAndValues.put_2(AdvertisementCampaignData.getInstance_0().f_NAME, l_name)
        l_hashMap := super.getRow_1(l_keysAndValues)
        if ((l_hashMap != JNull)) {
            return AdvertisementCampaign().jinit_AdvertisementCampaign_1(l_hashMap)
        } else {
            return JNull
        }
    }
    update_1(l_updatedValues) {
        super.updateWhere_3(EntryData.getInstance_0().getInstance_0().f_ID, l_updatedValues.get_1(EntryData.getInstance_0().getInstance_0().f_ID), l_updatedValues)
    }
    createTableStatement_0() {
        l_entryData := EntryData.getInstance_0().getInstance_0()
        l_advertisementCampaignData := AdvertisementCampaignData.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_CREATE_TABLE)
        l_stringBuffer.append_1(this.getTableName_0())
        l_stringBuffer.append_1(this.f_sqlStrings.f_START)
        l_stringBuffer.append_1(l_entryData.f_ID).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(StoreFrontData.getInstance_0().f_NAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_advertisementCampaignData.f_NAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_advertisementCampaignData.f_DESCRIPTION).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_advertisementCampaignData.f_CONFIG).append_1(this.f_sqlTypeStrings.f_BLOB_NOT_NULL).append_1(TimeData.getInstance_0().f_START).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(TimeData.getInstance_0().f_END).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(l_entryData.f_TIMECREATED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(l_entryData.f_LASTMODIFIED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.f_sqlStrings.f_PRIMARY_KEY).append_1(l_entryData.f_ID).append_1(this.f_sqlStrings.f_END)
        return l_stringBuffer.toString_0()
    }
    createTable_0() {
        l_returnStr := super.createTable_1(this.createTableStatement_0())
        return l_returnStr
    }
    dropTable_0() {
        return super.dropTable_0()
    }
    insert_1(l_values) {
        super.insert_1(l_values)
    }
}


