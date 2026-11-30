; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.commerce.inventory.item

class InventoryEntity extends AbSqlBean {
    static jinterfaces := " InventoryEntityInterface "
    f_logUtil := JNull
    f_basicItemData := JNull
    f_tableName := JNull

    initFields_InventoryEntity() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_basicItemData := BasicItemData.getInstance_0()
        this.f_tableName := "basicinventory"
    }
    jinit_InventoryEntity_0() {
        this.jinit_AbSqlBean_1(InventoryDbInitInfo().jinit_InventoryDbInitInfo_0())
        this.initFields_InventoryEntity()
        this.setTableName_1(this.f_tableName)
        return this
    }
    insert_1(l_values) {
        try {
            super.insert_1(l_values)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_INSERT)
            }
        } catch Any as jcaughtN74957e {
            jcaughtN74957 := JR.caught(jcaughtN74957e)
            if (JR.instanceOf(jcaughtN74957, "Exception")) {
                l_e := jcaughtN74957
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_INSERT, l_e)
            }
            } else {
                throw jcaughtN74957
            }
        }
    }
    delete_1(l_value) {
        try {
            super.deleteWhere_2(this.f_basicItemData.f_ID, l_value)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_commonStrings.f_delete)
            }
        } catch Any as jcaughtN75315e {
            jcaughtN75315 := JR.caught(jcaughtN75315e)
            if (JR.instanceOf(jcaughtN75315, "Exception")) {
                l_e := jcaughtN75315
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_commonStrings.f_delete, l_e)
            }
            } else {
                throw jcaughtN75315
            }
        }
    }
    getItems_1(l_storeFrontInterface) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
            this.f_logUtil.putF_3(("Getting Items For: " . l_storeFrontInterface.getName_0()), this, "getItems")
        }
        l_itemVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_keysAndValues := StdUtil.getInstance_0().createHashMap_0()
        l_itemHashMapVector := super.getRows_1(l_keysAndValues)
        l_size := l_itemHashMapVector.size_0()
        l_i := 0
        jforN76013 := true
        while ((jforN76013 ? (jforN76013 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_itemHashMap := l_itemHashMapVector.get_1(l_i)
            if ((l_itemHashMap != JNull)) {
                l_category := l_itemHashMap.get_1(this.f_basicItemData.f_CATEGORY)
                if (((!StringValidationUtil.getInstance_0().isEmpty_1(l_category)) && l_category.startsWith_1(l_storeFrontInterface.getCategoryPath_0()))) {
                    l_itemVector.add_1(BasicItem().jinit_BasicItem_1(l_itemHashMap))
                }
            }
        }
        return l_itemVector
    }
    getItem_1(l_id) {
        l_keysAndValues := StdUtil.getInstance_0().createHashMap_0()
        l_keysAndValues.put_2(this.f_basicItemData.f_ID, l_id)
        l_itemHashMap := super.getRow_1(l_keysAndValues)
        if ((l_itemHashMap != JNull)) {
            return BasicItem().jinit_BasicItem_1(l_itemHashMap)
        } else {
            return JNull
        }
    }
    getWeight_1(l_id) {
        return super.getField_3(this.f_basicItemData.f_ID, l_id, this.f_basicItemData.f_WEIGHT)
    }
    createTableStatement_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_CREATE_TABLE)
        l_stringBuffer.append_1(this.f_tableName)
        l_stringBuffer.append_1(this.f_sqlStrings.f_START)
        l_stringBuffer.append_1(this.f_basicItemData.f_ID)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_NUMBER)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_INBASKETS)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_WEIGHT)
        l_stringBuffer.append_1(" VARCHAR(20) NOT NULL,")
        l_stringBuffer.append_1(EntryData.getInstance_0().f_ENABLE)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_NEWORUSED)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_SUMMARY)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_DISTRIBUTOR)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_IDUSEDBYDISTRIBUTOR)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_PRODUCEDBY)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_PRODUCTIONDATE)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_STARTPRODUCTIONDATE)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_DESCRIPTION)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_BLOB_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_KEYWORDS)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_CATEGORY)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_TYPE)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_SMALLIMAGE)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_MEDIUMIMAGE)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_LARGEIMAGE)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(EntryData.getInstance_0().f_LASTMODIFIED)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(EntryData.getInstance_0().f_TIMECREATED)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_PRICE)
        l_stringBuffer.append_1(" VARCHAR(20) NOT NULL,")
        l_stringBuffer.append_1(this.f_basicItemData.f_COMMENT)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_BLOB_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_CUSTOMS)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_DOWNLOADS)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_GROUPS)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_OPTIONS)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_PERMISSIONS)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_SPECIALS)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(this.f_sqlStrings.f_PRIMARY_KEY)
        l_stringBuffer.append_1(this.f_basicItemData.f_ID)
        l_stringBuffer.append_1(this.f_sqlStrings.f_END)
        return l_stringBuffer.toString_0()
    }
    createTable_0() {
        return super.createTable_1(this.createTableStatement_0())
    }
    update_1(l_updatedValues) {
        super.updateWhere_3(this.f_basicItemData.f_ID, l_updatedValues.get_1(this.f_basicItemData.f_ID), l_updatedValues)
    }
    dropTable_0() {
        return super.dropTable_0()
    }
    deleteWhere_2(l_key, l_value) {
        super.deleteWhere_2(l_key, l_value)
    }
}


