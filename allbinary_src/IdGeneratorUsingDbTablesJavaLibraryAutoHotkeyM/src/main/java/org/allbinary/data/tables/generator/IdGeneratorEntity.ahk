; Generated Code Do Not Modify
; package org.allbinary.data.tables.generator

class IdGeneratorEntity extends AbSqlBean {
    static jinterfaces := " IdGeneratorEntityInterface "
    f_logUtil := JNull
    f_tableName := JNull
    f_tableData := JNull
    f_NAME := JNull
    f_VALUE := JNull

    initFields_IdGeneratorEntity() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_tableName := "idgenerator"
        this.f_NAME := "NAME"
        this.f_VALUE := "VALUE"
    }
    jinit_IdGeneratorEntity_0() {
        this.jinit_AbSqlBean_1(UserDbInitInfo().jinit_UserDbInitInfo_0())
        this.initFields_IdGeneratorEntity()
        this.f_tableData := StringMaker().jinit_StringMaker_0().append_1(this.f_sqlStrings.f_CREATE_TABLE).append_1(this.f_tableName).append_1(this.f_sqlStrings.f_START).append_1(this.f_NAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(this.f_VALUE).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.f_sqlStrings.f_PRIMARY_KEY).append_1(this.f_NAME).append_1(this.f_sqlStrings.f_END).toString_0()
        super.setTableName_1(this.f_tableName)
        return this
    }
    get_1(l_name) {
        l_keysAndValues := StdUtil.getInstance_0().createHashMap_0()
        l_keysAndValues.put_2(this.f_NAME, l_name)
        l_hashMap := super.getRow_1(l_keysAndValues)
        if (((l_hashMap.get_1(this.f_NAME)).compareTo_1(l_name) != 0)) {
            throw JR.throwable(Exception().jinit_Exception_1("results do not match"))
        }
        l_value := l_hashMap.get_1(this.f_VALUE)
        return Long.parseLong_1(l_value)
    }
    insert_1(l_values) {
        try {
            super.insert_1(l_values)
            this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_INSERT)
        } catch Any as jcaughtN72823e {
            jcaughtN72823 := JR.caught(jcaughtN72823e)
            if (JR.instanceOf(jcaughtN72823, "Exception")) {
                l_e := jcaughtN72823
            this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_INSERT, l_e)
            } else {
                throw jcaughtN72823
            }
        }
    }
    delete_1(l_value) {
        try {
            super.deleteWhere_2(this.f_NAME, l_value)
            this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_commonStrings.f_delete)
        } catch Any as jcaughtN73061e {
            jcaughtN73061 := JR.caught(jcaughtN73061e)
            if (JR.instanceOf(jcaughtN73061, "Exception")) {
                l_e := jcaughtN73061
            this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_commonStrings.f_delete, l_e)
            } else {
                throw jcaughtN73061
            }
        }
    }
    update_2(l_name, l_value) {
        l_map := StdUtil.getInstance_0().createHashMap_0()
        l_map.put_2(this.f_NAME, l_name)
        l_map.put_2(this.f_VALUE, l_value.toString_0())
        this.update_1(l_map)
    }
    update_1(l_hashMap) {
        super.updateWhere_3(this.f_NAME, l_hashMap.get_1(this.f_NAME), l_hashMap)
    }
    createTable_0() {
        l_returnStr := super.createTable_1(this.f_tableData)
        return l_returnStr
    }
    dropTable_0() {
        return super.dropTable_0()
    }
    deleteWhere_2(l_key, l_value) {
        super.deleteWhere_2(l_key, l_value)
    }
}


