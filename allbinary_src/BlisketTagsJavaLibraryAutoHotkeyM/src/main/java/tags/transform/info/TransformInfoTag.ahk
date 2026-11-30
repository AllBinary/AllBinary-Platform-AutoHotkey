; Generated Code Do Not Modify
; package tags.transform.info

class TransformInfoTag extends ModifyTag {
    f_logUtil := JNull
    f_name := JNull
    f_storeName := JNull
    f_objectFile := JNull
    f_anyType := JNull
    f_objectConfigFile := JNull
    f_objectConfig := JNull
    f_templateFile := JNull
    f_template := JNull
    f_dataFile := JNull
    f_data := JNull
    f_type := JNull

    initFields_TransformInfoTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_TransformInfoTag_0() {
        this.jinit_ModifyTag_1(TransformInfoRequestHelperFactory().jinit_TransformInfoRequestHelperFactory_0())
        this.initFields_TransformInfoTag()
        return this
    }
    jinit_TransformInfoTag_1(l_tagHelperFactoryInterface) {
        this.jinit_ModifyTag_1(l_tagHelperFactoryInterface)
        this.initFields_TransformInfoTag()
        return this
    }
    setName_1(l_value) {
        this.f_name := l_value
        this.getPropertiesHashMap_0().put_2(TransformInfoData.getInstance_0().f_NAME, this.f_name)
    }
    setStoreName_1(l_value) {
        this.f_storeName := l_value
        this.getPropertiesHashMap_0().put_2(StoreFrontData.getInstance_0().f_NAME, this.f_storeName)
    }
    setObjectFile_1(l_value) {
        this.f_objectFile := l_value
        this.getPropertiesHashMap_0().put_2(TransformInfoData.getInstance_0().f_OBJECTFILENAME, this.f_objectFile)
    }
    setObject_1(l_value) {
        this.f_anyType := l_value
        this.getPropertiesHashMap_0().put_2(TransformInfoData.getInstance_0().f_OBJECT, this.f_anyType)
    }
    setTemplateFile_1(l_value) {
        this.f_templateFile := l_value
        this.getPropertiesHashMap_0().put_2(TransformInfoData.getInstance_0().f_TEMPLATEFILENAME, this.f_templateFile)
    }
    setTemplate_1(l_value) {
        this.f_template := l_value
        this.getPropertiesHashMap_0().put_2(TransformInfoData.getInstance_0().f_TEMPLATE, this.f_template)
    }
    setDataFile_1(l_value) {
        this.f_dataFile := l_value
        this.getPropertiesHashMap_0().put_2(TransformInfoData.getInstance_0().f_DATAFILENAME, this.f_dataFile)
    }
    setData_1(l_value) {
        this.f_data := l_value
        this.getPropertiesHashMap_0().put_2(TransformInfoData.getInstance_0().f_DATA, this.f_data)
    }
    setObjectConfigFile_1(l_value) {
        this.f_objectConfigFile := l_value
        this.getPropertiesHashMap_0().put_2(TransformInfoData.getInstance_0().f_OBJECTCONFIGFILENAME, this.f_objectConfigFile)
    }
    setObjectConfig_1(l_value) {
        this.f_objectConfig := l_value
        this.getPropertiesHashMap_0().put_2(TransformInfoData.getInstance_0().f_OBJECTCONFIG, this.f_objectConfig)
    }
    setType_1(l_value) {
        this.f_type := l_value
        this.getPropertiesHashMap_0().put_2(OutputTypeData.getInstance_0().f_NAME, this.f_type)
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
            this.f_logUtil.putF_3(("TransformInfoTag type set: " . this.f_type), this, "setType")
        }
    }
    getName_0() {
        return this.f_name
    }
    getObjectFile_0() {
        return this.f_objectFile
    }
    doStartTag_0() {
        try {
            return super.doStartTag_0()
        } catch Any as jcaughtN71309e {
            jcaughtN71309 := JR.caught(jcaughtN71309e)
            if (JR.instanceOf(jcaughtN71309, "Exception")) {
                l_e := jcaughtN71309
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(TransformInfoTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN71309
            }
        }
    }
}


