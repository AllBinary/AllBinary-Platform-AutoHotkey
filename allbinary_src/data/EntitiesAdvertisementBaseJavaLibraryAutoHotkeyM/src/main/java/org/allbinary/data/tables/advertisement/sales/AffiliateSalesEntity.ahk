; Generated Code Do Not Modify
; package org.allbinary.data.tables.advertisement.sales

class AffiliateSalesEntity extends AbSqlBean {
    static jinterfaces := " AffiliateSalesEntityInterface "
    f_logUtil := JNull
    f_tableName := JNull

    initFields_AffiliateSalesEntity() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_tableName := "affiliate"
    }
    jinit_AffiliateSalesEntity_0() {
        this.jinit_AbSqlBean_1(UserDbInitInfo().jinit_UserDbInitInfo_0())
        this.initFields_AffiliateSalesEntity()
        this.setTableName_1(this.f_tableName)
        return this
    }
    delete_1(l_value) {
        try {
            super.deleteWhere_2(StoreFrontData.getInstance_0().f_NAME, l_value)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_commonStrings.f_delete)
            }
        } catch Any as jcaughtN72072e {
            jcaughtN72072 := JR.caught(jcaughtN72072e)
            if (JR.instanceOf(jcaughtN72072, "Exception")) {
                l_e := jcaughtN72072
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_commonStrings.f_delete, l_e)
            }
            } else {
                throw jcaughtN72072
            }
        }
    }
    createTableStatement_0() {
        l_entryData := EntryData.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_CREATE_TABLE)
        l_stringBuffer.append_1(this.getTableName_0())
        l_stringBuffer.append_1(this.f_sqlStrings.f_START)
        l_stringBuffer.append_1(l_entryData.f_ID).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(StoreFrontData.getInstance_0().f_NAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(GroupData.f_NAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(DynamicObjectData.f_NAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_entryData.f_TIMECREATED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(l_entryData.f_LASTMODIFIED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.f_sqlStrings.f_PRIMARY_KEY).append_1(l_entryData.f_ID).append_1(this.f_sqlStrings.f_END)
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


