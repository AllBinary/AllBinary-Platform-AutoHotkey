; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info

class TransformInfo extends JObject {
    static jinterfaces := " TransformInfoInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_abeClientInformation := JNull
    f_isChild := false
    f_name := JNull
    f_storeName := JNull
    f_objectFileName := JNull
    f_anyType := JNull
    f_objectConfigFileName := JNull
    f_objectConfigInterface := JNull
    f_template := JNull
    f_templateFileName := JNull
    f_dataFileName := JNull
    f_data := JNull

    initFields_TransformInfo() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_abeClientInformation := ServiceClientInformationInterfaceFactory.getInstance_0()
        this.f_isChild := false
        this.f_data := StringUtil.getInstance_0().f_EMPTY_STRING
    }
    jinit_TransformInfo_0() {
        this.jinit_JObject_0()
        this.initFields_TransformInfo()
        return this
    }
    jinit_TransformInfo_1(l_name) {
        this.jinit_JObject_0()
        this.initFields_TransformInfo()
        this.setName_1(l_name)
        return this
    }
    jinit_TransformInfo_5(l_name, l_objectFileName, l_objectConfigFileName, l_templateFileName, l_dataFileName) {
        this.jinit_JObject_0()
        this.initFields_TransformInfo()
        this.setName_1(l_name)
        this.setObjectFile_1(l_objectFileName)
        this.setObjectConfigFile_1(l_objectConfigFileName)
        this.setTemplateFile_1(l_templateFileName)
        this.setDataFile_1(l_dataFileName)
        return this
    }
    override_1(l_hashMap) {
        l_transformInfoData := TransformInfoData.getInstance_0()
        l_stringValidationUtil := StringValidationUtil.getInstance_0()
        l_aName := l_hashMap.get_1(l_transformInfoData.f_NAME)
        if ((!l_stringValidationUtil.isEmpty_1(l_aName))) {
            this.f_name := l_aName
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("TransformInfo properties overridden for: ")
            l_stringBuffer.append_1(this.getName_0())
            l_stringBuffer.append_1("`n properties: ")
            l_stringBuffer.append_1(l_hashMap.toString_0())
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "override(HashMap hashMap)")
        }
        l_aStoreName := l_hashMap.get_1(StoreFrontData.getInstance_0().f_NAME)
        if ((!l_stringValidationUtil.isEmpty_1(l_aStoreName))) {
            this.f_storeName := l_aStoreName
        }
        l_aObjectFileName := l_hashMap.get_1(l_transformInfoData.f_OBJECTFILENAME)
        if ((!l_stringValidationUtil.isEmpty_1(l_aObjectFileName))) {
            this.f_objectFileName := l_aObjectFileName
        }
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(URLGLOBALS.getMainPath_0())
        l_stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().f_XSLPATH)
        l_stringBuffer.append_1(this.f_storeName)
        l_stringBuffer.append_1(AbPathData.getInstance_0().f_SEPARATOR)
        l_fileAbPath := AbPath().jinit_AbPath_2(l_stringBuffer.toString_0(), StringUtil.getInstance_0().f_EMPTY_STRING)
        l_aObject := l_hashMap.get_1(l_transformInfoData.f_OBJECT)
        if ((!l_stringValidationUtil.isEmpty_1(l_aObject))) {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("TransformInfo override view Object for: " . this.getName_0()), this, "override(HashMap hashMap)")
            }
            l_fileDataString := CryptFileReader().jinit_CryptFileReader_2(TransformInfoObjectData.getInstance_0().f_UNCRYPTED_EXTENSION, TransformInfoObjectData.getInstance_0().f_ENCRYPTED_EXTENSION).get_1(AbPath().jinit_AbPath_2(l_fileAbPath.toString_0(), l_aObject))
            if ((l_fileDataString != JNull)) {
                this.f_anyType := l_fileDataString
            }
        }
        if ((!l_stringValidationUtil.isEmpty_1(l_hashMap.get_1(l_transformInfoData.f_OBJECTCONFIG)))) {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("TransformInfo override ObjectConfig for: " . this.getName_0()), this, "override(HashMap hashMap)")
            }
            this.setObjectConfig_1(l_hashMap.get_1(l_transformInfoData.f_OBJECTCONFIG))
        }
        l_objectConfigFileName := l_hashMap.get_1(l_transformInfoData.f_OBJECTCONFIGFILENAME)
        if ((!l_stringValidationUtil.isEmpty_1(l_objectConfigFileName))) {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("TransformInfo override ObjectConfig File for: " . this.getName_0()), this, "override(HashMap hashMap)")
            }
            this.setObjectConfigFile_1(l_objectConfigFileName)
        }
        l_type := l_hashMap.get_1(OutputTypeData.getInstance_0().f_NAME)
        if ((!l_stringValidationUtil.isEmpty_1(l_type))) {
            if ((this.getObjectConfigInterface_0() == JNull)) {
                this.setObjectConfigInterface_1(TransformInfoObjectConfig().jinit_TransformInfoObjectConfig_1(this))
            }
            this.getObjectConfigInterface_0().setOutputTypeName_1(l_type)
        }
        l_aTemplateFileName := l_hashMap.get_1(l_transformInfoData.f_TEMPLATEFILENAME)
        if ((!l_stringValidationUtil.isEmpty_1(l_aTemplateFileName))) {
            this.f_templateFileName := l_aTemplateFileName
        }
        l_aTemplate := l_hashMap.get_1(l_transformInfoData.f_TEMPLATE)
        if ((!l_stringValidationUtil.isEmpty_1(l_aTemplate))) {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("TransformInfo override Template for: " . this.getName_0()), this, "override(HashMap hashMap)")
            }
            l_fileDataString := CryptFileReader().jinit_CryptFileReader_2(TransformInfoTemplateData.getInstance_0().f_UNCRYPTED_EXTENSION, TransformInfoTemplateData.getInstance_0().f_ENCRYPTED_EXTENSION).get_1(AbPath().jinit_AbPath_2(l_fileAbPath.toString_0(), l_aTemplate))
            if ((!l_stringValidationUtil.isEmpty_1(l_fileDataString))) {
                this.f_template := l_fileDataString
            }
        }
        l_aDataFileName := l_hashMap.get_1(l_transformInfoData.f_DATAFILENAME)
        if ((!l_stringValidationUtil.isEmpty_1(l_aDataFileName))) {
            this.f_dataFileName := l_aDataFileName
        }
        l_aData := l_hashMap.get_1(l_transformInfoData.f_DATA)
        if ((!l_stringValidationUtil.isEmpty_1(l_aData))) {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("TransformInfo override Data for: " . this.getName_0()), this, "override(HashMap hashMap)")
            }
            l_fileDataString := CryptFileReader().jinit_CryptFileReader_2(TransformInfoDataData.getInstance_0().f_UNCRYPTED_EXTENSION, TransformInfoDataData.getInstance_0().f_ENCRYPTED_EXTENSION).get_1(AbPath().jinit_AbPath_2(l_fileAbPath.toString_0(), l_aData))
            if ((!l_stringValidationUtil.isEmpty_1(l_fileDataString))) {
                this.f_data := l_fileDataString
            }
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Name: ")
            l_stringBuffer.append_1(l_aName)
            l_stringBuffer.append_1("`nTemp Object File: ")
            l_stringBuffer.append_1(l_aObject)
            l_stringBuffer.append_1("`nTemp Object Config File: ")
            l_stringBuffer.append_1(this.getObjectConfigFilePath_0().toString_0())
            l_stringBuffer.append_1("`nTemp Template File: ")
            l_stringBuffer.append_1(l_aTemplate)
            l_stringBuffer.append_1("`nTemp Data File: ")
            l_stringBuffer.append_1(l_aData)
            l_stringBuffer.append_1("`nStore Name: ")
            l_stringBuffer.append_1(l_aStoreName)
            l_stringBuffer.append_1("`nObjectFile: ")
            l_stringBuffer.append_1(this.getObjectFile_0())
            l_stringBuffer.append_1("->TransformInfo")
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "TransformInfoInterface(HashMap)")
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORY)) {
            this.f_logUtil.putF_3(this.log_0(), this, "override")
        }
    }
    log_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("Name: ")
        l_stringBuffer.append_1(this.f_name)
        l_stringBuffer.append_1("`nObject File: ")
        l_stringBuffer.append_1(this.f_objectFileName)
        l_stringBuffer.append_1("`nObject Config File Path: ")
        l_stringBuffer.append_1(this.getObjectConfigFile_0())
        l_stringBuffer.append_1("`nTemplate File: ")
        l_stringBuffer.append_1(this.f_templateFileName)
        l_stringBuffer.append_1("`nData File: ")
        l_stringBuffer.append_1(this.f_dataFileName)
        l_stringBuffer.append_1("`nStore Name: ")
        l_stringBuffer.append_1(this.f_storeName)
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_NEW_LINE)
        l_stringBuffer.append_1(this.getObjectFile_0())
        l_stringBuffer.append_1("->TransformInfo")
        l_stringBuffer.append_1("TransformInfoInterface(HashMap)")
        return l_stringBuffer.toString_0()
    }
    setName_1(l_value) {
        this.f_name := l_value
    }
    setStoreName_1(l_value) {
        this.f_storeName := l_value
    }
    getStoreName_0() {
        return this.f_storeName
    }
    setObject_1(l_anyType) {
        this.f_anyType := l_anyType
    }
    setObjectFile_1(l_value) {
        this.f_objectFileName := l_value
    }
    setTemplate_1(l_value) {
        this.f_template := l_value
    }
    setTemplateFile_1(l_value) {
        this.f_templateFileName := l_value
    }
    setObjectConfigFileName_1(l_value) {
        this.f_objectConfigFileName := l_value
    }
    setObjectConfigFile_1(l_value) {
        this.f_objectConfigFileName := l_value
        this.setObjectConfigInterface_1(TransformInfoObjectConfigAndManipulatorFactory.getInstance_0().getInstance_3(this.f_abeClientInformation, this, this.getObjectConfigFilePath_0()))
    }
    setObjectConfig_1(l_value) {
        l_document := DomDocumentHelper.create_1(l_value)
        this.setObjectConfigInterface_1(TransformInfoObjectConfigAndManipulatorFactory.getInstance_0().getInstance_3(this.f_abeClientInformation, this, l_document))
    }
    setDataFile_1(l_value) {
        this.f_dataFileName := l_value
    }
    setData_1(l_value) {
        this.f_data := l_value
    }
    getName_0() {
        return this.f_name
    }
    getObject_0() {
        return this.f_anyType
    }
    getObjectFile_0() {
        return this.f_objectFileName
    }
    getTemplate_0() {
        return this.f_template
    }
    getTemplateFile_0() {
        return this.f_templateFileName
    }
    getTemplateFilePath_0() {
        return AbFilePath().jinit_AbFilePath_1(this.getTemplateFile_0())
    }
    getObjectConfigFilePath_0() {
        return AbFilePath().jinit_AbFilePath_1(this.getObjectConfigFile_0())
    }
    getDataFilePath_0() {
        return AbFilePath().jinit_AbFilePath_1(this.getDataFile_0())
    }
    getObjectConfigFile_0() {
        return this.f_objectConfigFileName
    }
    getData_0() {
        l_stringValidationUtil := StringValidationUtil.getInstance_0()
        l_dataFileString := this.getDataFile_0()
        if ((!l_stringValidationUtil.isEmpty_1(l_dataFileString))) {
            try {
                l_fileData := CryptFileReader().jinit_CryptFileReader_2(TransformInfoDataData.getInstance_0().f_UNCRYPTED_EXTENSION, TransformInfoDataData.getInstance_0().f_ENCRYPTED_EXTENSION).get_1(this.getDataFilePath_0())
                if ((!l_stringValidationUtil.isEmpty_1(this.f_data))) {
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                        this.f_logUtil.putF_3(("Data File overriding existing data: " . JR.str(this.getDataFilePath_0())), this, "getData()")
                    }
                }
                this.f_data := l_fileData
            } catch Any as jcaughtN81598e {
                jcaughtN81598 := JR.caught(jcaughtN81598e)
                if (JR.instanceOf(jcaughtN81598, "Exception")) {
                    l_e := jcaughtN81598
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                    this.f_logUtil.put_4(("Could Not Load Data from: " . JR.str(this.getDataFile_0())), this, "getData()", l_e)
                }
                } else {
                    throw jcaughtN81598
                }
            }
        }
        try {
            if ((!l_stringValidationUtil.isEmpty_1(this.f_data))) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                    this.f_logUtil.putF_3(("Data: " . XmlDocumentHelper.toString_1(DomDocumentHelper.create_1(this.f_data))), this, "getData()")
                }
            } else {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                    l_stringBuffer := StringMaker().jinit_StringMaker_0()
                    l_stringBuffer.append_1("Name: ")
                    l_stringBuffer.append_1(this.f_name)
                    l_stringBuffer.append_1("`nEmpty Data For: ")
                    l_stringBuffer.append_1(l_dataFileString)
                    l_stringBuffer.append_1("`nPath: ")
                    l_stringBuffer.append_1(this.getDataFilePath_0().toFileSystemString_0())
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "getData()")
                    }
                }
            }
        } catch Any as jcaughtN82067e {
            jcaughtN82067 := JR.caught(jcaughtN82067e)
            if (JR.instanceOf(jcaughtN82067, "Exception")) {
                l_e := jcaughtN82067
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4(("Could Not Preview Data: " . this.f_data), this, "getData()", l_e)
            }
            } else {
                throw jcaughtN82067
            }
        }
        return this.f_data
    }
    getDataDocument_0() {
        l_localData := this.getData_0()
        l_stringValidationUtil := StringValidationUtil.getInstance_0()
        if (l_stringValidationUtil.isEmpty_1(l_localData)) {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.putF_3("No Data So Creating New Document", this, "getDataDocument()")
            }
            return DomDocumentHelper.create_0()
        } else {
            l_document := DomDocumentHelper.create_1(l_localData)
            return l_document
        }
    }
    getDataFile_0() {
        return this.f_dataFileName
    }
    toHashMap_0() {
        l_transformInfoData := TransformInfoData.getInstance_0()
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(l_transformInfoData.f_NAME, this.f_name)
        l_hashMap.put_2(StoreFrontData.getInstance_0().f_NAME, this.f_storeName)
        l_hashMap.put_2(l_transformInfoData.f_OBJECTFILENAME, this.f_objectFileName)
        l_hashMap.put_2(l_transformInfoData.f_OBJECT, this.f_anyType)
        l_hashMap.put_2(l_transformInfoData.f_OBJECTCONFIGFILENAME, this.getObjectConfigFile_0())
        l_hashMap.put_2(l_transformInfoData.f_OBJECTCONFIG, Encoder.encode_1(this.getObjectConfigInterface_0().toString_0().getBytes_0()))
        l_hashMap.put_2(l_transformInfoData.f_TEMPLATEFILENAME, this.f_templateFileName)
        l_hashMap.put_2(l_transformInfoData.f_TEMPLATE, this.f_template)
        l_hashMap.put_2(l_transformInfoData.f_DATAFILENAME, this.f_dataFileName)
        l_hashMap.put_2(l_transformInfoData.f_DATA, Encoder.encode_1(this.f_data.getBytes_0()))
        l_calendar := Calendar.getInstance_0()
        l_time := JString.newString_1(l_calendar.getTimeInMillis_0().toString_0())
        l_hashMap.put_2(EntryData.getInstance_0().f_LASTMODIFIED, l_time)
        return l_hashMap
    }
    toVector_0() {
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_vector.add_1(this.f_name)
        l_vector.add_1(this.f_storeName)
        l_vector.add_1(this.f_objectFileName)
        l_vector.add_1(this.f_anyType)
        l_vector.add_1(this.getObjectConfigFile_0())
        l_vector.add_1(Encoder.encode_1(this.getObjectConfigInterface_0().toString_0().getBytes_0()))
        l_vector.add_1(this.f_templateFileName)
        l_vector.add_1(this.f_template)
        l_vector.add_1(this.f_dataFileName)
        l_vector.add_1(Encoder.encode_1(this.f_data.getBytes_0()))
        l_calendar := Calendar.getInstance_0()
        l_time := JString.newString_1(l_calendar.getTimeInMillis_0().toString_0())
        l_vector.add_1(l_time)
        l_vector.add_1(l_time)
        return l_vector
    }
    getKey_0() {
        return this.getName_0()
    }
    setChild_0() {
        this.f_isChild := true
    }
    isChild_0() {
        return this.f_isChild
    }
    getObjectConfigInterface_0() {
        return this.f_objectConfigInterface
    }
    setObjectConfigInterface_1(l_objectConfigInterface) {
        this.f_objectConfigInterface := l_objectConfigInterface
    }
}


