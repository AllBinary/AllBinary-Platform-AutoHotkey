; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.commerce.inventory.item.options

class BasicOptionItemsEntity extends AbSqlBean {
    static jinterfaces := " BasicOptionItemsEntityInterface "
    f_logUtil := JNull
    f_basicItemData := JNull
    f_tableName := JNull

    initFields_BasicOptionItemsEntity() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_basicItemData := BasicItemData.getInstance_0()
        this.f_tableName := "basicoptionitems"
    }
    jinit_BasicOptionItemsEntity_0() {
        this.jinit_AbSqlBean_1(InventoryDbInitInfo().jinit_InventoryDbInitInfo_0())
        this.initFields_BasicOptionItemsEntity()
        this.setTableName_1(this.f_tableName)
        return this
    }
    insert_1(l_values) {
        try {
            super.insert_1(l_values)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_INSERT)
            }
        } catch Any as jcaughtN72240e {
            jcaughtN72240 := JR.caught(jcaughtN72240e)
            if (JR.instanceOf(jcaughtN72240, "Exception")) {
                l_e := jcaughtN72240
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_INSERT, l_e)
            }
            } else {
                throw jcaughtN72240
            }
        }
    }
    delete_1(l_value) {
        try {
            super.deleteWhere_2(this.f_basicItemData.f_ID, l_value)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_commonStrings.f_delete)
            }
        } catch Any as jcaughtN72598e {
            jcaughtN72598 := JR.caught(jcaughtN72598e)
            if (JR.instanceOf(jcaughtN72598, "Exception")) {
                l_e := jcaughtN72598
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_commonStrings.f_delete, l_e)
            }
            } else {
                throw jcaughtN72598
            }
        }
    }
    createTableStatement_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_CREATE_TABLE).append_1(this.f_tableName).append_1(this.f_sqlStrings.f_START).append_1(this.f_basicItemData.f_ID).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(BasicOptionItemData.f_OPTION_ONE_TITLE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(BasicOptionItemData.f_DEFAULT_OPTION_ITEM).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(BasicOptionItemData.f_DEFAULT_OPTION_VALUE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(BasicOptionItemData.f_OPTION_ONE_ONE_ITEM).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(BasicOptionItemData.f_OPTION_ONE_ONE_VALUE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(BasicOptionItemData.f_OPTION_ONE_TWO_ITEM).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(BasicOptionItemData.f_OPTION_ONE_TWO_VALUE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(BasicOptionItemData.f_OPTION_ONE_THREE_ITEM).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(BasicOptionItemData.f_OPTION_ONE_THREE_VALUE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(BasicOptionItemData.f_OPTION_ONE_FOUR_ITEM).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(BasicOptionItemData.f_OPTION_ONE_FOUR_VALUE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(BasicOptionItemData.f_OPTION_ONE_FIVE_ITEM).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(BasicOptionItemData.f_OPTION_ONE_FIVE_VALUE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(BasicOptionItemData.f_OPTION_ONE_SIX_ITEM).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(BasicOptionItemData.f_OPTION_ONE_SIX_VALUE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(BasicOptionItemData.f_OPTION_ONE_SEVEN_ITEM).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(BasicOptionItemData.f_OPTION_ONE_SEVEN_VALUE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(BasicOptionItemData.f_OPTION_ONE_EIGHT_ITEM).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(BasicOptionItemData.f_OPTION_ONE_EIGHT_VALUE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(BasicOptionItemData.f_OPTION_ONE_NINE_ITEM).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(BasicOptionItemData.f_OPTION_ONE_NINE_VALUE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(EntryData.getInstance_0().f_TIMECREATED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(EntryData.getInstance_0().f_LASTMODIFIED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.f_sqlStrings.f_PRIMARY_KEY).append_1(this.f_basicItemData.f_ID).append_1(this.f_sqlStrings.f_END)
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


