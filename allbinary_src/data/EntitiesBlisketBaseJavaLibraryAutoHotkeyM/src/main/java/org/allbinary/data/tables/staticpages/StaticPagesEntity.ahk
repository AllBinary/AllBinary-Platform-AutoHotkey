; Generated Code Do Not Modify
; package org.allbinary.data.tables.staticpages

class StaticPagesEntity extends AbSqlBean {
    static jinterfaces := " StaticPagesEntityInterface "
    f_logUtil := JNull
    f_basicItemData := JNull
    f_TABLENAME := JNull

    initFields_StaticPagesEntity() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_basicItemData := BasicItemData.getInstance_0()
        this.f_TABLENAME := "staticpages"
    }
    jinit_StaticPagesEntity_0() {
        this.jinit_AbSqlBean_1(StaticPagesDbInitInfo().jinit_StaticPagesDbInitInfo_0())
        this.initFields_StaticPagesEntity()
        this.setTableName_1(this.f_TABLENAME)
        return this
    }
    insert_1(l_values) {
        try {
            super.insert_1(l_values)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_INSERT)
            }
        } catch Any as jcaughtN73283e {
            jcaughtN73283 := JR.caught(jcaughtN73283e)
            if (JR.instanceOf(jcaughtN73283, "Exception")) {
                l_e := jcaughtN73283
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_INSERT, l_e)
            }
            } else {
                throw jcaughtN73283
            }
        }
    }
    getFile_2(l_store, l_keywords) {
        l_whereHashMap := StdUtil.getInstance_0().createHashMap_0()
        l_whereHashMap.put_2(StoreFrontData.getInstance_0().f_NAME, l_store)
        l_whereHashMap.put_2(this.f_basicItemData.f_KEYWORDS, l_keywords)
        l_file := super.getField_2(l_whereHashMap, SearchData.f_PAGE)
        return l_file
    }
    delete_1(l_keywords) {
        super.deleteWhere_2(this.f_basicItemData.f_KEYWORDS, l_keywords)
    }
    dropTable_0() {
        l_returnStr := super.dropTable_0()
        return l_returnStr
    }
    update_1(l_updatedValues) {
        super.updateWhere_3(this.f_basicItemData.f_KEYWORDS, l_updatedValues.get_1(this.f_basicItemData.f_KEYWORDS), l_updatedValues)
    }
    createTableStatement_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_CREATE_TABLE).append_1(this.f_TABLENAME).append_1(this.f_sqlStrings.f_START).append_1(StoreFrontData.getInstance_0().f_NAME).append_1(this.f_sqlTypeStrings.f_SIXTY_CHAR_COLUMN_NOT_NULL).append_1(this.f_basicItemData.f_KEYWORDS).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(SearchData.f_PAGE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(this.f_sqlStrings.f_PRIMARY_KEY).append_1(StoreFrontData.getInstance_0().f_NAME).append_1(CommonSeps.getInstance_0().f_COMMA_SEP).append_1(this.f_basicItemData.f_KEYWORDS).append_1(this.f_sqlStrings.f_END)
        return l_stringBuffer.toString_0()
    }
    createTable_0() {
        return super.createTable_1(this.createTableStatement_0())
    }
}


