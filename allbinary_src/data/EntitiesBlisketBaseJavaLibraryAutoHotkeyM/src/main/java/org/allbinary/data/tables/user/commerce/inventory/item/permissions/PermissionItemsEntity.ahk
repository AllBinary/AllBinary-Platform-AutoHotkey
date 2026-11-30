; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.commerce.inventory.item.permissions

class PermissionItemsEntity extends AbSqlBean {
    static jinterfaces := " PermissionItemsEntityInterface "
    f_logUtil := JNull
    f_basicItemData := JNull
    f_tableName := JNull

    initFields_PermissionItemsEntity() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_basicItemData := BasicItemData.getInstance_0()
        this.f_tableName := "permissionitems"
    }
    jinit_PermissionItemsEntity_0() {
        this.jinit_AbSqlBean_1(InventoryDbInitInfo().jinit_InventoryDbInitInfo_0())
        this.initFields_PermissionItemsEntity()
        this.setTableName_1(this.f_tableName)
        return this
    }
    insert_1(l_values) {
        try {
            super.insert_1(l_values)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_INSERT)
            }
        } catch Any as jcaughtN72165e {
            jcaughtN72165 := JR.caught(jcaughtN72165e)
            if (JR.instanceOf(jcaughtN72165, "Exception")) {
                l_e := jcaughtN72165
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_INSERT, l_e)
            }
            } else {
                throw jcaughtN72165
            }
        }
    }
    delete_1(l_value) {
        try {
            super.deleteWhere_2(this.f_basicItemData.f_ID, l_value)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_commonStrings.f_delete)
            }
        } catch Any as jcaughtN72523e {
            jcaughtN72523 := JR.caught(jcaughtN72523e)
            if (JR.instanceOf(jcaughtN72523, "Exception")) {
                l_e := jcaughtN72523
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_commonStrings.f_delete, l_e)
            }
            } else {
                throw jcaughtN72523
            }
        }
    }
    createTableStatement_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_CREATE_TABLE).append_1(this.f_tableName).append_1(this.f_sqlStrings.f_START).append_1(this.f_basicItemData.f_ID).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.f_basicItemData.f_NUMBER).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(EntryData.getInstance_0().f_ENABLE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PermissionItemData.f_WHO).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(PermissionItemData.f_WHAT).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(PermissionItemData.f_TYPE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(PermissionItemData.f_REMOTE_ADDR).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(PermissionItemData.f_START_TIME).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(PermissionItemData.f_END_TIME).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.f_basicItemData.f_PRICE).append_1(" DECIMAL (11,2) NOT NULL,").append_1(EntryData.getInstance_0().f_TIMECREATED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(EntryData.getInstance_0().f_LASTMODIFIED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.f_sqlStrings.f_PRIMARY_KEY).append_1(this.f_basicItemData.f_ID).append_1(this.f_sqlStrings.f_END)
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


