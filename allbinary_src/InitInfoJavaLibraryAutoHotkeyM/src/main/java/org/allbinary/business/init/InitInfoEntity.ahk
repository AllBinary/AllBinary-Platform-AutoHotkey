; Generated Code Do Not Modify
; package org.allbinary.business.init

class InitInfoEntity extends InitSql {
    f_NAME := JNull
    f_NOTHING := JNull
    f_tableName := JNull
    f_tableData := JNull
    f_NOT_IN_DB := JNull
    f_METHOD_GET := JNull
    f_METHOD_IS := JNull
    f_METHOD_ADD := JNull
    f_CREATED_SUCCESS := JNull
    f_FAILED_TO_CREATE := JNull

    initFields_InitInfoEntity() {
        this.f_NAME := "InitInfoEntity"
        this.f_NOTHING := "NOTHING"
        this.f_tableName := "initdata"
        this.f_NOT_IN_DB := "Not In DB"
        this.f_METHOD_GET := "get()"
        this.f_METHOD_IS := "is()"
        this.f_METHOD_ADD := "add()"
        this.f_CREATED_SUCCESS := " Created Successfully"
        this.f_FAILED_TO_CREATE := "Failed to create "
    }
    jinit_InitInfoEntity_0() {
        this.jinit_InitSql_1(UserDbInitInfo().jinit_UserDbInitInfo_0())
        this.initFields_InitInfoEntity()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_CREATE_TABLE)
        l_stringBuffer.append_1(this.f_tableName)
        l_stringBuffer.append_1(this.f_sqlStrings.f_START)
        l_stringBuffer.append_1(this.f_NOTHING)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(InitInfo.getInstance_0().f_TESTING_7)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(InitInfo.getInstance_0().f_TESTHTMLPATH_12)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(InitInfo.getInstance_0().f_MAINPATH_8)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_sqlStrings.f_PRIMARY_KEY)
        l_stringBuffer.append_1(this.f_NOTHING)
        l_stringBuffer.append_1(this.f_sqlStrings.f_END)
        this.f_tableData := l_stringBuffer.toString_0()
        this.setTable_1(this.f_tableName)
        return this
    }
    get_0() {
        try {
            l_keyAndValue := StdUtil.getInstance_0().createHashMap_0()
            l_keyAndValue.put_2(this.f_NOTHING, this.f_NOTHING)
            l_hashMap := this.getRow_1(l_keyAndValue)
            if ((l_hashMap != JNull)) {
                InitInfo.getInstance_0().set_1(l_hashMap)
                return true
            } else {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADER)) {
                    PreLogUtil.put_3(this.f_NOT_IN_DB, this.f_NAME, this.f_METHOD_GET)
                }
                return false
            }
        } catch Any as jcaughtN72941e {
            jcaughtN72941 := JR.caught(jcaughtN72941e)
            if (JR.instanceOf(jcaughtN72941, "Exception")) {
                l_e := jcaughtN72941
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADERERROR)) {
                PreLogUtil.putOE_4(this.f_commonStrings.f_EXCEPTION, this.f_NAME, this.f_METHOD_GET, l_e)
            }
            return false
            } else {
                throw jcaughtN72941
            }
        }
    }
    is_0() {
        try {
            l_keyAndValue := StdUtil.getInstance_0().createHashMap_0()
            l_keyAndValue.put_2(this.f_NOTHING, this.f_NOTHING)
            l_hashMap := this.getRow_1(l_keyAndValue)
            if ((l_hashMap != JNull)) {
                return true
            } else {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADER)) {
                    PreLogUtil.put_3(this.f_NOT_IN_DB, this.f_NAME, this.f_METHOD_IS)
                }
                return false
            }
        } catch Any as jcaughtN73498e {
            jcaughtN73498 := JR.caught(jcaughtN73498e)
            if (JR.instanceOf(jcaughtN73498, "Exception")) {
                l_e := jcaughtN73498
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADERERROR)) {
                PreLogUtil.putOE_4(this.f_commonStrings.f_EXCEPTION, this.f_NAME, this.f_METHOD_IS, l_e)
            }
            return false
            } else {
                throw jcaughtN73498
            }
        }
    }
    update_0() {
        this.updateWhere_3(this.f_NOTHING, this.f_NOTHING, InitInfo.getInstance_0().toHashMap_0())
    }
    add_0() {
        try {
            l_values := BasicArrayListD().jinit_BasicArrayListD_0()
            l_values.add_1(this.f_NOTHING)
            l_values.add_1(InitInfo.getInstance_0().getTesting_0())
            l_values.add_1(InitInfo.getInstance_0().getTestHtmlPath_0())
            l_values.add_1(InitInfo.getInstance_0().getMainPath_0())
            this.insert_1(l_values)
        } catch Any as jcaughtN74100e {
            jcaughtN74100 := JR.caught(jcaughtN74100e)
            if (JR.instanceOf(jcaughtN74100, "Exception")) {
                l_e := jcaughtN74100
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADERERROR)) {
                PreLogUtil.putOE_4(this.f_commonStrings.f_EXCEPTION, this.f_NAME, this.f_METHOD_ADD, l_e)
            }
            } else {
                throw jcaughtN74100
            }
        }
    }
    createTable_0() {
        if (super.createTable_1(this.f_tableData)) {
            return (this.f_tableName . this.f_CREATED_SUCCESS)
        } else {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.f_FAILED_TO_CREATE)
            l_stringBuffer.append_1(this.f_tableData)
            l_stringBuffer.append_1(AbPathData.getInstance_0().f_EXTENSION_SEP)
            return l_stringBuffer.toString_0()
        }
    }
}


