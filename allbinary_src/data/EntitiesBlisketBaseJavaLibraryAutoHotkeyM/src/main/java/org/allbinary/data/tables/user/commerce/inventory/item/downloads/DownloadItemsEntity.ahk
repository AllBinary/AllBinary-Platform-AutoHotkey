; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.commerce.inventory.item.downloads

class DownloadItemsEntity extends AbSqlBean {
    static jinterfaces := " DownloadItemsEntityInterface "
    f_logUtil := JNull
    f_basicItemData := JNull
    f_tableName := JNull

    initFields_DownloadItemsEntity() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_basicItemData := BasicItemData.getInstance_0()
        this.f_tableName := "downloaditems"
    }
    jinit_DownloadItemsEntity_0() {
        this.jinit_AbSqlBean_1(InventoryDbInitInfo().jinit_InventoryDbInitInfo_0())
        this.initFields_DownloadItemsEntity()
        this.setTableName_1(this.f_tableName)
        return this
    }
    insert_1(l_values) {
        try {
            super.insert_1(l_values)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_INSERT)
            }
        } catch Any as jcaughtN73492e {
            jcaughtN73492 := JR.caught(jcaughtN73492e)
            if (JR.instanceOf(jcaughtN73492, "Exception")) {
                l_e := jcaughtN73492
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_INSERT, l_e)
            }
            } else {
                throw jcaughtN73492
            }
        }
    }
    delete_1(l_value) {
        try {
            super.deleteWhere_2(DownloadItemData.f_ID, l_value)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_commonStrings.f_delete)
            }
        } catch Any as jcaughtN73850e {
            jcaughtN73850 := JR.caught(jcaughtN73850e)
            if (JR.instanceOf(jcaughtN73850, "Exception")) {
                l_e := jcaughtN73850
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_commonStrings.f_delete, l_e)
            }
            } else {
                throw jcaughtN73850
            }
        }
    }
    update_1(l_updatedValues) {
        super.updateWhere_3(DownloadItemData.f_ID, l_updatedValues.get_1(DownloadItemData.f_ID), l_updatedValues)
    }
    getForItem_1(l_id) {
        l_returnVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_keysAndValues := StdUtil.getInstance_0().createHashMap_0()
        l_keysAndValues.put_2(this.f_basicItemData.f_ID, l_id)
        l_vector := super.getRows_1(l_keysAndValues)
        l_size := l_vector.size_0()
        l_index := 0
        jforN74613 := true
        while ((jforN74613 ? (jforN74613 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_hashMap := l_vector.get_1(l_index)
            l_returnVector.add_1(DownloadableItem().jinit_DownloadableItem_1(l_hashMap))
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
            this.f_logUtil.putF_3(("Found: " . JR.str(l_size)), this, "getForItem")
        }
        return l_returnVector
    }
    getForItem_2(l_id, l_downloadItemId) {
        l_returnVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_keysAndValues := StdUtil.getInstance_0().createHashMap_0()
        l_keysAndValues.put_2(this.f_basicItemData.f_ID, l_id)
        l_keysAndValues.put_2(DownloadItemData.f_ID, l_downloadItemId)
        l_vector := super.getRows_1(l_keysAndValues)
        l_size := l_vector.size_0()
        l_index := 0
        jforN75253 := true
        while ((jforN75253 ? (jforN75253 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_hashMap := l_vector.get_1(l_index)
            l_returnVector.add_1(DownloadableItem().jinit_DownloadableItem_1(l_hashMap))
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
            this.f_logUtil.putF_3(("Found: " . JR.str(l_size)), this, "getForItem")
        }
        return l_returnVector
    }
    createTableStatement_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_CREATE_TABLE).append_1(this.f_tableName).append_1(this.f_sqlStrings.f_START).append_1(DownloadItemData.f_ID).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.f_basicItemData.f_ID).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(EntryData.getInstance_0().f_ENABLE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(DownloadItemData.f_SPECIAL_NAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(DownloadItemData.f_VERSION).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(DownloadItemData.f_CHANGES).append_1(this.f_sqlTypeStrings.f_BLOB_NOT_NULL).append_1(DownloadItemData.f_SYSTEM).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(DownloadItemData.f_PLATFORM).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(DownloadItemData.f_LICENSE_FILE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(DownloadItemData.f_FILE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(DownloadItemData.f_SIZE).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(DownloadItemData.f_VALID_TIME).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(DownloadItemData.f_RETRIES).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(EntryData.getInstance_0().f_TIMECREATED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(EntryData.getInstance_0().f_LASTMODIFIED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.f_sqlStrings.f_PRIMARY_KEY).append_1(DownloadItemData.f_ID).append_1(this.f_sqlStrings.f_END)
        return l_stringBuffer.toString_0()
    }
    createTable_0() {
        return super.createTable_1(this.createTableStatement_0())
    }
    dropTable_0() {
        return super.dropTable_0()
    }
}


