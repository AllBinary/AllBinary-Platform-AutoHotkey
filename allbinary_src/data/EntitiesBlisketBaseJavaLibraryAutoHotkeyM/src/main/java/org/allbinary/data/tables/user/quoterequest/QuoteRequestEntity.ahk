; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.quoterequest

class QuoteRequestEntity extends AbSqlBean {
    static jinterfaces := " QuoteRequestEntityInterface "
    f_logUtil := JNull
    f_tableName := JNull

    initFields_QuoteRequestEntity() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_tableName := "quoterequest"
    }
    jinit_QuoteRequestEntity_0() {
        this.jinit_AbSqlBean_1(UserDbInitInfo().jinit_UserDbInitInfo_0())
        this.initFields_QuoteRequestEntity()
        this.setTableName_1(this.f_tableName)
        return this
    }
    insert_1(l_values) {
        try {
            super.insert_1(l_values)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_INSERT)
            }
        } catch Any as jcaughtN73358e {
            jcaughtN73358 := JR.caught(jcaughtN73358e)
            if (JR.instanceOf(jcaughtN73358, "Exception")) {
                l_e := jcaughtN73358
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_INSERT, l_e)
            }
            } else {
                throw jcaughtN73358
            }
        }
    }
    get_2(l_userName, l_id) {
        l_row := StdUtil.getInstance_0().createHashMap_0()
        l_row.put_2(UserData.f_USERNAME, l_userName)
        l_row.put_2(QuoteRequestData.getInstance_0().f_ID, JInteger.toString_1(l_id))
        l_quoteRequestHashMap := super.getRow_1(l_row)
        if ((l_quoteRequestHashMap != JNull)) {
            return QuoteRequest().jinit_QuoteRequest_1(l_quoteRequestHashMap)
        } else {
            return JNull
        }
    }
    getIds_1(l_userName) {
        return super.getColumnWhere_3(QuoteRequestData.getInstance_0().f_ID, UserData.f_USERNAME, l_userName)
    }
    deleteWhere_2(l_key, l_value) {
        try {
            super.deleteWhere_2(l_key, l_value)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, "deleteWhere")
            }
        } catch Any as jcaughtN74197e {
            jcaughtN74197 := JR.caught(jcaughtN74197e)
            if (JR.instanceOf(jcaughtN74197, "Exception")) {
                l_e := jcaughtN74197
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "deleteWhere", l_e)
            }
            } else {
                throw jcaughtN74197
            }
        }
    }
    createTableStatement_0() {
        l_quoteRequestData := QuoteRequestData.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_CREATE_TABLE).append_1(this.f_tableName).append_1(this.f_sqlStrings.f_START)
        l_stringBuffer.append_1(l_quoteRequestData.f_ID).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(UserData.f_USERNAME)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_quoteRequestData.f_PROJECT_INFO)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_BLOB_NOT_NULL)
        l_stringBuffer.append_1(l_quoteRequestData.f_CUSTOMER_COMMENTS)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_BLOB_NOT_NULL)
        l_stringBuffer.append_1(l_quoteRequestData.f_BUDGET)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_BLOB_NOT_NULL)
        l_stringBuffer.append_1(l_quoteRequestData.f_TIMEFRAME)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_BLOB_NOT_NULL)
        l_stringBuffer.append_1(l_quoteRequestData.f_COMMENTS)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_BLOB_NOT_NULL)
        l_stringBuffer.append_1(EntryData.getInstance_0().f_TIMECREATED)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(EntryData.getInstance_0().f_LASTMODIFIED)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(this.f_sqlStrings.f_PRIMARY_KEY)
        l_stringBuffer.append_1(l_quoteRequestData.f_ID)
        l_stringBuffer.append_1(this.f_sqlStrings.f_END)
        return l_stringBuffer.toString_0()
    }
    createTable_0() {
        return super.createTable_1(this.createTableStatement_0())
    }
    dropTable_0() {
        l_result := JString.newString_1(super.dropTable_0())
        return l_result
    }
    update_2(l_userName, l_updatedValues) {
        super.updateWhere_3(UserData.f_USERNAME, l_userName, l_updatedValues)
    }
}


