; Generated Code Do Not Modify
; package org.allbinary.data.tables.transform.info

class TransformInfoEntity extends AbSqlBean {
    static jinterfaces := " TransformInfoEntityInterface "
    f_logUtil := JNull
    f_tableName := JNull
    f_abeClientInformation := JNull
    f_transformInfoFactoryInterface := JNull
    f_transformInfoObjectConfigAndManipulatorFactoryInterface := JNull
    f_transformInfoObjectConfigGeneratorFactoryInterface := JNull

    initFields_TransformInfoEntity() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_tableName := "transforminfo"
        this.f_abeClientInformation := ServiceClientInformationInterfaceFactory.getInstance_0()
    }
    jinit_TransformInfoEntity_3(l_transformInfoObjectConfigGeneratorFactoryInterface, l_transformInfoObjectConfigAndManipulatorFactoryInterface, l_transformInfoFactoryInterface) {
        this.jinit_AbSqlBean_1(UserDbInitInfo().jinit_UserDbInitInfo_0())
        this.initFields_TransformInfoEntity()
        this.setTableName_1(this.f_tableName)
        this.f_transformInfoObjectConfigGeneratorFactoryInterface := l_transformInfoObjectConfigGeneratorFactoryInterface
        this.f_transformInfoObjectConfigAndManipulatorFactoryInterface := l_transformInfoObjectConfigAndManipulatorFactoryInterface
        this.f_transformInfoFactoryInterface := l_transformInfoFactoryInterface
        return this
    }
    insert_1(l_values) {
        try {
            super.insert_1(l_values)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_INSERT)
            }
        } catch Any as jcaughtN75020e {
            jcaughtN75020 := JR.caught(jcaughtN75020e)
            if (JR.instanceOf(jcaughtN75020, "Exception")) {
                l_e := jcaughtN75020
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_INSERT, l_e)
            }
            } else {
                throw jcaughtN75020
            }
        }
    }
    delete_1(l_value) {
        try {
            super.deleteWhere_2(TransformInfoData.getInstance_0().f_NAME, l_value)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_commonStrings.f_delete)
            }
        } catch Any as jcaughtN75378e {
            jcaughtN75378 := JR.caught(jcaughtN75378e)
            if (JR.instanceOf(jcaughtN75378, "Exception")) {
                l_e := jcaughtN75378
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_commonStrings.f_delete, l_e)
            }
            } else {
                throw jcaughtN75378
            }
        }
    }
    get_3(l_name, l_propertiesHashMap, l_pageContext) {
        l_transformInfoData := TransformInfoData.getInstance_0()
        l_keysAndValues := StdUtil.getInstance_0().createHashMap_0()
        l_keysAndValues.put_2(l_transformInfoData.f_NAME, l_name)
        l_hashMap := super.getRow_1(l_keysAndValues)
        if ((l_hashMap != JNull)) {
            l_anyType := l_hashMap.get_1(l_transformInfoData.f_OBJECTCONFIG)
            if ((l_anyType != JNull)) {
                l_string := l_anyType
                l_hashMap.put_2(l_transformInfoData.f_OBJECTCONFIG, JString.newString_1(Encoder.decode_1(l_string)))
            }
            l_objectData := l_hashMap.get_1(l_transformInfoData.f_DATA)
            if ((l_objectData != JNull)) {
                l_string := l_objectData
                l_hashMap.put_2(l_transformInfoData.f_DATA, JString.newString_1(Encoder.decode_1(l_string)))
            }
            return this.f_transformInfoFactoryInterface.getInstance_3(l_hashMap, l_propertiesHashMap, l_pageContext)
        } else {
            return JNull
        }
    }
    getObjectConfigs_1(l_storeName) {
        l_objectConfigVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_objectConfigColumnVector := this.getColumnWhere_3(TransformInfoData.getInstance_0().f_OBJECTCONFIG, StoreFrontData.getInstance_0().f_NAME, l_storeName)
        l_size := l_objectConfigColumnVector.size_0()
        l_i := 0
        jforN76776 := true
        while ((jforN76776 ? (jforN76776 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_objectConfigString := l_objectConfigColumnVector.get_1(l_i)
            l_objectConfigString := JString.newString_1(Encoder.decode_1(l_objectConfigString))
            l_objectConfigVector.add_1(this.f_transformInfoObjectConfigAndManipulatorFactoryInterface.getInstance_3(this.f_abeClientInformation, this, DomDocumentHelper.create_1(l_objectConfigString)))
        }
        return l_objectConfigVector
    }
    getNames_1(l_storeName) {
        l_viewNameVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_columnVector := this.getColumnWhere_3(TransformInfoData.getInstance_0().f_NAME, StoreFrontData.getInstance_0().f_NAME, l_storeName)
        l_size := l_columnVector.size_0()
        l_i := 0
        jforN77326 := true
        while ((jforN77326 ? (jforN77326 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_viewNameString := l_columnVector.get_1(l_i)
            l_viewNameVector.add_1(l_viewNameString)
        }
        return l_viewNameVector
    }
    createTableStatement_0() {
        l_transformInfoData := TransformInfoData.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_CREATE_TABLE)
        l_stringBuffer.append_1(this.f_tableName)
        l_stringBuffer.append_1(this.f_sqlStrings.f_START)
        l_stringBuffer.append_1(l_transformInfoData.f_NAME)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(StoreFrontData.getInstance_0().f_NAME)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_transformInfoData.f_OBJECTFILENAME)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_transformInfoData.f_OBJECT)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_BLOB_NOT_NULL)
        l_stringBuffer.append_1(l_transformInfoData.f_OBJECTCONFIGFILENAME)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_transformInfoData.f_OBJECTCONFIG)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_BLOB_NOT_NULL)
        l_stringBuffer.append_1(l_transformInfoData.f_TEMPLATEFILENAME)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_transformInfoData.f_TEMPLATE)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_BLOB_NOT_NULL)
        l_stringBuffer.append_1(l_transformInfoData.f_DATAFILENAME)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_transformInfoData.f_DATA)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_BLOB_NOT_NULL)
        l_stringBuffer.append_1(EntryData.getInstance_0().f_LASTMODIFIED)
        l_stringBuffer.append_1(EntryData.getInstance_0().f_TIMECREATED)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(this.f_sqlStrings.f_PRIMARY_KEY)
        l_stringBuffer.append_1(l_transformInfoData.f_NAME)
        l_stringBuffer.append_1(this.f_sqlStrings.f_END)
        return l_stringBuffer.toString_0()
    }
    createTable_0() {
        return super.createTable_1(this.createTableStatement_0())
    }
    update_1(l_updatedValues) {
        super.updateWhere_3(TransformInfoData.getInstance_0().f_NAME, l_updatedValues.get_1(TransformInfoData.getInstance_0().f_NAME), l_updatedValues)
    }
    dropTable_0() {
        return super.dropTable_0()
    }
}


