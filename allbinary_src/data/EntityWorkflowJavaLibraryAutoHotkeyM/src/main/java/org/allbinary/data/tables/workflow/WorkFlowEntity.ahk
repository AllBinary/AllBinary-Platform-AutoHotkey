; Generated Code Do Not Modify
; package org.allbinary.data.tables.workflow

class WorkFlowEntity extends AbSqlBean {
    static jinterfaces := " WorkFlowEntityInterface "
    f_logUtil := JNull
    f_abeClientInformation := JNull
    f_tableName := JNull
    f_METHOD_GET := JNull
    f_METHOD_UPDATE := JNull

    initFields_WorkFlowEntity() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_abeClientInformation := ServiceClientInformationInterfaceFactory.getInstance_0()
        this.f_tableName := "workflows"
        this.f_METHOD_GET := "get()"
        this.f_METHOD_UPDATE := "update"
    }
    jinit_WorkFlowEntity_0() {
        this.jinit_AbSqlBean_1(UserDbInitInfo().jinit_UserDbInitInfo_0())
        this.initFields_WorkFlowEntity()
        this.setTableName_1(this.f_tableName)
        return this
    }
    insert_1(l_values) {
        try {
            super.insert_1(l_values)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_INSERT)
            }
        } catch Any as jcaughtN73972e {
            jcaughtN73972 := JR.caught(jcaughtN73972e)
            if (JR.instanceOf(jcaughtN73972, "Exception")) {
                l_e := jcaughtN73972
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_INSERT, l_e)
            }
            } else {
                throw jcaughtN73972
            }
        }
    }
    delete_2(l_name, l_storeName) {
        try {
            l_keysAndValues := StdUtil.getInstance_0().createHashMap_0()
            l_keysAndValues.put_2(WorkFlowData.getInstance_0().f_NAME, l_name)
            l_keysAndValues.put_2(StoreFrontData.getInstance_0().f_NAME, l_storeName)
            super.deleteWhere_1(l_keysAndValues)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_commonStrings.f_delete)
            }
        } catch Any as jcaughtN74337e {
            jcaughtN74337 := JR.caught(jcaughtN74337e)
            if (JR.instanceOf(jcaughtN74337, "Exception")) {
                l_e := jcaughtN74337
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_commonStrings.f_delete, l_e)
            }
            } else {
                throw jcaughtN74337
            }
        }
    }
    get_2(l_name, l_storeName) {
        try {
            l_keysAndValues := StdUtil.getInstance_0().createHashMap_0()
            l_keysAndValues.put_2(WorkFlowData.getInstance_0().f_NAME, l_name)
            l_keysAndValues.put_2(StoreFrontData.getInstance_0().f_NAME, l_storeName)
            l_hashMap := super.getRow_1(l_keysAndValues)
            return DbWorkFlowFactory.getInstance_0().getInstance_2(this.f_abeClientInformation, l_hashMap)
        } catch Any as jcaughtN74916e {
            jcaughtN74916 := JR.caught(jcaughtN74916e)
            if (JR.instanceOf(jcaughtN74916, "LicensingException")) {
                l_e := jcaughtN74916
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_METHOD_GET, l_e)
            }
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN74916, "Exception")) {
                l_e := jcaughtN74916
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_METHOD_GET, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN74916
            }
        }
    }
    get_1(l_storeName) {
        try {
            l_workFlowsVector := BasicArrayListD().jinit_BasicArrayListD_0()
            l_keysAndValues := StdUtil.getInstance_0().createHashMap_0()
            l_keysAndValues.put_2(StoreFrontData.getInstance_0().f_NAME, l_storeName)
            l_hashMapVector := super.getRows_1(l_keysAndValues)
            l_size := l_hashMapVector.size_0()
            l_i := 0
            jforN75890 := true
            while ((jforN75890 ? (jforN75890 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
                l_workFlowHashMap := l_hashMapVector.get_1(l_i)
                if ((l_workFlowHashMap != JNull)) {
                    l_workFlowsVector.add_1(DbWorkFlowFactory.getInstance_0().getInstance_2(this.f_abeClientInformation, l_workFlowHashMap))
                }
            }
            return l_workFlowsVector
        } catch Any as jcaughtN75649e {
            jcaughtN75649 := JR.caught(jcaughtN75649e)
            if (JR.instanceOf(jcaughtN75649, "Exception")) {
                l_e := jcaughtN75649
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_METHOD_GET, l_e)
            }
            return JNull
            } else {
                throw jcaughtN75649
            }
        }
    }
    update_1(l_updatedValues) {
        try {
            l_wherekeysAndValues := StdUtil.getInstance_0().createHashMap_0()
            l_wherekeysAndValues.put_2(WorkFlowData.getInstance_0().f_NAME, l_updatedValues.get_1(WorkFlowData.getInstance_0().f_NAME))
            l_wherekeysAndValues.put_2(StoreFrontData.getInstance_0().f_NAME, l_updatedValues.get_1(StoreFrontData.getInstance_0().f_NAME))
            super.updateWhere_2(l_wherekeysAndValues, l_updatedValues)
        } catch Any as jcaughtN76356e {
            jcaughtN76356 := JR.caught(jcaughtN76356e)
            if (JR.instanceOf(jcaughtN76356, "Exception")) {
                l_e := jcaughtN76356
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_METHOD_UPDATE, l_e)
            }
            } else {
                throw jcaughtN76356
            }
        }
    }
    createTableStatement_0() {
        l_workFlowData := WorkFlowData.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_CREATE_TABLE).append_1(this.f_tableName).append_1(this.f_sqlStrings.f_START).append_1(l_workFlowData.f_NAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(StoreFrontData.getInstance_0().f_NAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(DynamicObjectData.f_NAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_workFlowData.f_DATA).append_1(this.f_sqlTypeStrings.f_BLOB_NOT_NULL).append_1(EntryData.getInstance_0().f_TIMECREATED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(EntryData.getInstance_0().f_LASTMODIFIED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.f_sqlStrings.f_PRIMARY_KEY).append_1(l_workFlowData.f_NAME).append_1(this.f_sqlStrings.f_END)
        return l_stringBuffer.toString_0()
    }
    createTable_0() {
        return super.createTable_1(this.createTableStatement_0())
    }
    dropTable_0() {
        return super.dropTable_0()
    }
}


