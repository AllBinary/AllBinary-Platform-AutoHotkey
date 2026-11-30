; Generated Code Do Not Modify
; package org.allbinary.data.tables.log

class LogTableEntity extends AbSqlBean {
    static jinterfaces := " LogTableEntityInterface "
    f_tableName := JNull

    initFields_LogTableEntity() {
        this.f_tableName := "log"
    }
    jinit_LogTableEntity_0() {
        this.jinit_AbSqlBean_1(LogDbInitInfo().jinit_LogDbInitInfo_0())
        this.initFields_LogTableEntity()
        this.setTableName_1(this.f_tableName)
        return this
    }
    createTableStatement_0() {
        l_abeHttpRequestInfoData := AbeHttpRequestInfoData.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_CREATE_TABLE).append_1(this.f_tableName).append_1(this.f_sqlStrings.f_START).append_1(this.f_sqlStrings.f_ID).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_abeHttpRequestInfoData.f_HTTP_USER_AGENT).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_abeHttpRequestInfoData.f_REMOTE_HOST).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN).append_1(l_abeHttpRequestInfoData.f_REMOTE_ADDRESS).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_abeHttpRequestInfoData.f_REQUEST_FILE_PATH).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_abeHttpRequestInfoData.f_REMOTE_PORT).append_1(this.f_sqlTypeStrings.f_MAX_INT_UNSIGNED_NOT_NULL).append_1(EntryData.getInstance_0().f_TIMECREATED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.f_sqlStrings.f_PRIMARY_KEY).append_1(this.f_sqlStrings.f_ID).append_1(this.f_sqlStrings.f_END)
        return l_stringBuffer.toString_0()
    }
    createTable_0() {
        return super.createTable_1(this.createTableStatement_0())
    }
    deleteWhere_2(l_key, l_value) {
        super.deleteWhere_2(l_key, l_value)
    }
    insert_1(l_values) {
        super.insert_1(l_values)
    }
    dropTable_0() {
        return super.dropTable_0()
    }
}


