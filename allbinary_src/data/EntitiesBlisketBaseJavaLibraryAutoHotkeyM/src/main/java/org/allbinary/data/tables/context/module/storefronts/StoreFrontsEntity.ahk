; Generated Code Do Not Modify
; package org.allbinary.data.tables.context.module.storefronts

class StoreFrontsEntity extends AbSqlBean {
    static jinterfaces := " StoreFrontsEntityInterface "
    f_logUtil := JNull
    f_tableName := JNull

    initFields_StoreFrontsEntity() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_tableName := "storefronts"
    }
    jinit_StoreFrontsEntity_0() {
        this.jinit_AbSqlBean_1(UserDbInitInfo().jinit_UserDbInitInfo_0())
        this.initFields_StoreFrontsEntity()
        this.setTableName_1(this.f_tableName)
        return this
    }
    insert_1(l_values) {
        try {
            super.insert_1(l_values)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_INSERT)
            }
        } catch Any as jcaughtN74306e {
            jcaughtN74306 := JR.caught(jcaughtN74306e)
            if (JR.instanceOf(jcaughtN74306, "Exception")) {
                l_e := jcaughtN74306
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_INSERT, l_e)
            }
            } else {
                throw jcaughtN74306
            }
        }
    }
    delete_1(l_value) {
        try {
            super.deleteWhere_2(StoreFrontData.getInstance_0().f_NAME, l_value)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_commonStrings.f_delete)
            }
        } catch Any as jcaughtN74664e {
            jcaughtN74664 := JR.caught(jcaughtN74664e)
            if (JR.instanceOf(jcaughtN74664, "Exception")) {
                l_e := jcaughtN74664
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_commonStrings.f_delete, l_e)
            }
            } else {
                throw jcaughtN74664
            }
        }
    }
    getStoreFrontInterface_1(l_name) {
        l_keysAndValues := StdUtil.getInstance_0().createHashMap_0()
        l_keysAndValues.put_2(StoreFrontData.getInstance_0().f_NAME, l_name)
        l_storeHashMap := super.getRow_1(l_keysAndValues)
        if ((l_storeHashMap != JNull)) {
            return StoreFront().jinit_StoreFront_1(l_storeHashMap)
        } else {
            return StoreFront().jinit_StoreFront_0()
        }
    }
    getStoreFrontNames_0() {
        l_storeFrontNames := super.getColumn_1(StoreFrontData.getInstance_0().f_NAME)
        return l_storeFrontNames
    }
    update_1(l_updatedValues) {
        super.updateWhere_3(StoreFrontData.getInstance_0().f_NAME, l_updatedValues.get_1(StoreFrontData.getInstance_0().f_NAME), l_updatedValues)
    }
    createTableStatement_0() {
        l_storeFrontData := StoreFrontData.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_CREATE_TABLE)
        l_stringBuffer.append_1(this.f_tableName)
        l_stringBuffer.append_1(this.f_sqlStrings.f_START)
        l_stringBuffer.append_1(l_storeFrontData.f_NAME)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_SIXTY_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_storeFrontData.f_HOMEHOSTNAME)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_storeFrontData.f_HOMEHOSTNAMEPATH)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_storeFrontData.f_HOSTNAME)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_storeFrontData.f_HOSTNAMEPATH)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_storeFrontData.f_TESTHOMEHOSTNAME)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_storeFrontData.f_TESTHOMEHOSTNAMEPATH)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_storeFrontData.f_TESTHOSTNAME)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_storeFrontData.f_TESTHOSTNAMEPATH)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_storeFrontData.f_IMAGEPATH)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_storeFrontData.f_STATICPATH)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_storeFrontData.f_CATEGORYPATH)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_storeFrontData.f_INVENTORYCONTROL)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_storeFrontData.f_CONFIGURATION)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_BLOB_NOT_NULL)
        l_stringBuffer.append_1(l_storeFrontData.f_SUBSTORES)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_storeFrontData.f_TAGLOCATION)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_storeFrontData.f_PACKAGELOCATION)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_storeFrontData.f_FTP)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_storeFrontData.f_FTPPATH)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_storeFrontData.f_FTPUSERNAME)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_storeFrontData.f_FTPPASSWORD)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_storeFrontData.f_TESTFTP)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_storeFrontData.f_TESTFTPPATH)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_storeFrontData.f_TESTFTPUSERNAME)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_storeFrontData.f_TESTFTPPASSWORD)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(EntryData.getInstance_0().f_TIMECREATED)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(EntryData.getInstance_0().getInstance_0().f_LASTMODIFIED)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(this.f_sqlStrings.f_PRIMARY_KEY)
        l_stringBuffer.append_1(l_storeFrontData.f_NAME)
        l_stringBuffer.append_1(this.f_sqlStrings.f_END)
        return l_stringBuffer.toString_0()
    }
    createTable_0() {
        return super.createTable_1(this.createTableStatement_0())
    }
    dropTable_0() {
        return super.dropTable_0()
    }
}


