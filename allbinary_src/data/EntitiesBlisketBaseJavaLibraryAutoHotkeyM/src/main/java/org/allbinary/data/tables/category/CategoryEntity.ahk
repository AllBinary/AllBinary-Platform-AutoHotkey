; Generated Code Do Not Modify
; package org.allbinary.data.tables.category

class CategoryEntity extends AbSqlBean {
    static jinterfaces := " CategoryEntityInterface "
    f_logUtil := JNull
    f_tableName := JNull

    initFields_CategoryEntity() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_tableName := "categories"
    }
    jinit_CategoryEntity_1(l_categoryFactoryInterface) {
        this.jinit_AbSqlBean_1(InventoryDbInitInfo().jinit_InventoryDbInitInfo_0())
        this.initFields_CategoryEntity()
        this.setTableName_1(this.f_tableName)
        return this
    }
    jinit_CategoryEntity_0() {
        this.jinit_AbSqlBean_1(InventoryDbInitInfo().jinit_InventoryDbInitInfo_0())
        this.initFields_CategoryEntity()
        this.setTableName_1(this.f_tableName)
        return this
    }
    insert_1_Category(l_category) {
        try {
            l_categoryVector := l_category.toVector_0()
            l_values := BasicArrayListD().jinit_BasicArrayListD_0()
            l_values.add_1(l_categoryVector.get_1(0))
            l_values.add_1(l_categoryVector.get_1(1))
            super.insert_1(l_values)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_INSERT)
            }
        } catch Any as jcaughtN73987e {
            jcaughtN73987 := JR.caught(jcaughtN73987e)
            if (JR.instanceOf(jcaughtN73987, "Exception")) {
                l_e := jcaughtN73987
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_INSERT, l_e)
            }
            } else {
                throw jcaughtN73987
            }
        }
    }
    delete_1(l_value) {
        try {
            super.deleteWhere_2(CategoryData.getInstance_0().f_NAME, l_value)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_commonStrings.f_delete)
            }
        } catch Any as jcaughtN74523e {
            jcaughtN74523 := JR.caught(jcaughtN74523e)
            if (JR.instanceOf(jcaughtN74523, "Exception")) {
                l_e := jcaughtN74523
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_commonStrings.f_delete, l_e)
            }
            } else {
                throw jcaughtN74523
            }
        }
    }
    createTableStatement_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_CREATE_TABLE)
        l_stringBuffer.append_1(this.f_tableName)
        l_stringBuffer.append_1(this.f_sqlStrings.f_START)
        l_stringBuffer.append_1(CategoryData.getInstance_0().f_NAME)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(CategoryData.getInstance_0().f_LEVEL)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(this.f_sqlStrings.f_PRIMARY_KEY)
        l_stringBuffer.append_1(CategoryData.getInstance_0().f_NAME)
        l_stringBuffer.append_1(this.f_sqlStrings.f_END)
        return l_stringBuffer.toString_0()
    }
    createTable_0() {
        return super.createTable_1(this.createTableStatement_0())
    }
    update_1(l_updatedValues) {
        super.updateWhere_3(CategoryData.getInstance_0().f_NAME, l_updatedValues.get_1(CategoryData.getInstance_0().f_NAME), l_updatedValues)
    }
    dropTable_0() {
        return super.dropTable_0()
    }
    insert_1_BasicArrayList(l_values) {
        super.insert_1(l_values)
    }
    insert_1(a1) {
        if (JR.isA(a1, "Category"))
            return this.insert_1_Category(a1)
        if (JR.isA(a1, "BasicArrayList"))
            return this.insert_1_BasicArrayList(a1)
        return this.insert_1_Category(a1)
    }
}


