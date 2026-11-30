; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.commerce.inventory.item.groups

class BasicGroupItemsEntity extends AbSqlBean {
    static jinterfaces := " BasicGroupItemsEntityInterface "
    f_logUtil := JNull
    f_basicItemData := JNull
    f_tableName := JNull

    initFields_BasicGroupItemsEntity() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_basicItemData := BasicItemData.getInstance_0()
        this.f_tableName := "basicgroupeditems"
    }
    jinit_BasicGroupItemsEntity_0() {
        this.jinit_AbSqlBean_1(InventoryDbInitInfo().jinit_InventoryDbInitInfo_0())
        this.initFields_BasicGroupItemsEntity()
        this.setTableName_1(this.f_tableName)
        return this
    }
    insert_1(l_values) {
        try {
            super.insert_1(l_values)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_INSERT)
            }
        } catch Any as jcaughtN72185e {
            jcaughtN72185 := JR.caught(jcaughtN72185e)
            if (JR.instanceOf(jcaughtN72185, "Exception")) {
                l_e := jcaughtN72185
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_INSERT, l_e)
            }
            } else {
                throw jcaughtN72185
            }
        }
    }
    delete_1(l_value) {
        try {
            super.deleteWhere_2(this.f_basicItemData.f_ID, l_value)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_commonStrings.f_delete)
            }
        } catch Any as jcaughtN72543e {
            jcaughtN72543 := JR.caught(jcaughtN72543e)
            if (JR.instanceOf(jcaughtN72543, "Exception")) {
                l_e := jcaughtN72543
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_commonStrings.f_delete, l_e)
            }
            } else {
                throw jcaughtN72543
            }
        }
    }
    createTableStatement_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_CREATE_TABLE).append_1(this.f_tableName).append_1(this.f_sqlStrings.f_START).append_1(this.f_basicItemData.f_ID).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(BasicGroupItemData.f_ITEM_ONE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(BasicGroupItemData.f_ITEM_TWO).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(BasicGroupItemData.f_ITEM_THREE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(BasicGroupItemData.f_ITEM_FOUR).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(BasicGroupItemData.f_ITEM_FIVE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(BasicGroupItemData.f_ITEM_SIX).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(BasicGroupItemData.f_ITEM_SEVEN).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(BasicGroupItemData.f_ITEM_EIGHT).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(BasicGroupItemData.f_ITEM_NINE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(BasicGroupItemData.f_ITEM_TEN).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(EntryData.getInstance_0().f_TIMECREATED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(EntryData.getInstance_0().f_LASTMODIFIED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.f_sqlStrings.f_PRIMARY_KEY).append_1(this.f_basicItemData.f_ID).append_1(this.f_sqlStrings.f_END)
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
}


