; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info

class TransformInfoHttp extends TransformInfo {
    static jinterfaces := " TransformInfoHttpInterface "
    f_logUtil := JNull
    f_abContext := JNull

    initFields_TransformInfoHttp() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_TransformInfoHttp_3_HashMap_PageContext_boolean(l_propertiesHashMap, l_pageContext, l_crud) {
        this.jinit_TransformInfo_0()
        this.initFields_TransformInfoHttp()
        this.f_abContext := AbContext().jinit_AbContext_2(l_propertiesHashMap, l_pageContext)
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Properties HashMap: " . l_propertiesHashMap.toString_0()), this, "Constructor(HashMap, PageContext, boolean)")
        }
        this.override_1(l_propertiesHashMap)
        return this
    }
    jinit_TransformInfoHttp_3_HttpServletRequest_HashMap_PageContext(l_request, l_propertiesHashMap, l_pageContext) {
        this.jinit_TransformInfo_0()
        this.initFields_TransformInfoHttp()
        this.f_abContext := AbContext().jinit_AbContext_2(l_propertiesHashMap, l_pageContext)
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Properties HashMap: " . l_propertiesHashMap.toString_0()), this, "Constructor(HttpServletRequest, HashMap, PageContext)")
        }
        this.set_1(RequestParams().jinit_RequestParams_1(l_request).toHashMap_0())
        this.override_1(l_propertiesHashMap)
        return this
    }
    jinit_TransformInfoHttp_3_HashMap_HashMap_PageContext(l_databaseHashMap, l_propertiesHashMap, l_pageContext) {
        this.jinit_TransformInfo_0()
        this.initFields_TransformInfoHttp()
        this.f_abContext := AbContext().jinit_AbContext_2(l_propertiesHashMap, l_pageContext)
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Properties HashMap: " . l_propertiesHashMap.toString_0()), this, "Constructor(HashMap, HashMap, PageContext)")
        }
        this.set_1(l_databaseHashMap)
        return this
    }
    jinit_TransformInfoHttp_2(l_propertiesHashMap, l_pageContext) {
        this.jinit_TransformInfo_0()
        this.initFields_TransformInfoHttp()
        this.f_abContext := AbContext().jinit_AbContext_2(l_propertiesHashMap, l_pageContext)
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Properties HashMap: " . l_propertiesHashMap.toString_0()), this, "Constructor(HashMap, PageContext)")
        }
        this.set_1(l_propertiesHashMap)
        return this
    }
    jinit_TransformInfoHttp_1(l_parentViewOfThisTransformInfoInterface) {
        this.jinit_TransformInfo_0()
        this.initFields_TransformInfoHttp()
        this.f_abContext := AbContext().jinit_AbContext_2(l_parentViewOfThisTransformInfoInterface.getPropertiesHashMap_0(), l_parentViewOfThisTransformInfoInterface.getPageContext_0())
        return this
    }
    set_1(l_hashMap) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Properties HashMap: " . l_hashMap.toString_0()), this, "set()")
        }
        l_transformInfoData := TransformInfoData.getInstance_0()
        this.setName_1(l_hashMap.get_1(l_transformInfoData.f_NAME))
        this.setStoreName_1(l_hashMap.get_1(StoreFrontData.getInstance_0().f_NAME))
        this.setObjectFile_1(l_hashMap.get_1(l_transformInfoData.f_OBJECTFILENAME))
        this.setObject_1(l_hashMap.get_1(l_transformInfoData.f_OBJECT))
        l_stringValidationUtil := StringValidationUtil.getInstance_0()
        l_objectConfigString := l_hashMap.get_1(l_transformInfoData.f_OBJECTCONFIG)
        if (l_stringValidationUtil.isValidRequired_3(l_objectConfigString, 10, AbSqlData.f_MAXBLOB)) {
            this.setObjectConfig_1(l_objectConfigString)
        } else {
            this.setObjectConfig_1(TransformInfoObjectConfig().jinit_TransformInfoObjectConfig_1(this).toString_0())
        }
        if ((!l_stringValidationUtil.isEmpty_1(l_hashMap.get_1(l_transformInfoData.f_OBJECTCONFIGFILENAME)))) {
            this.setObjectConfigFile_1(l_hashMap.get_1(l_transformInfoData.f_OBJECTCONFIGFILENAME))
        }
        this.setTemplateFile_1(l_hashMap.get_1(l_transformInfoData.f_TEMPLATEFILENAME))
        this.setTemplate_1(l_hashMap.get_1(l_transformInfoData.f_TEMPLATE))
        this.setDataFile_1(l_hashMap.get_1(l_transformInfoData.f_DATAFILENAME))
        this.setData_1(l_hashMap.get_1(l_transformInfoData.f_DATA))
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORY)) {
            this.f_logUtil.putF_3(this.log_0(), this, "set()")
        }
    }
    getWeblisketSession_0() {
        return this.f_abContext.getWeblisketSession_0()
    }
    getPageContext_0() {
        return this.f_abContext.getPageContext_0()
    }
    getPropertiesHashMap_0() {
        return this.f_abContext.getPropertiesHashMap_0()
    }
    getTemplateFilePath_0() {
        return AbPath().jinit_AbPath_2((URLGLOBALS.getMainPath_0() . FREEBLISKET_PATH_GLOBALS.getInstance_0().f_XSLPATH), this.getTemplateFile_0())
    }
    getObjectConfigFilePath_0() {
        return AbPath().jinit_AbPath_2((URLGLOBALS.getMainPath_0() . FREEBLISKET_PATH_GLOBALS.getInstance_0().f_XSLPATH), this.getObjectConfigFile_0())
    }
    getDataFilePath_0() {
        return AbPath().jinit_AbPath_2((URLGLOBALS.getMainPath_0() . FREEBLISKET_PATH_GLOBALS.getInstance_0().f_XSLPATH), this.getDataFile_0())
    }
    jinit_TransformInfoHttp_3(a1, a2, a3) {
        if (JR.isA(a1, "HashMap") && JR.isA(a2, "PageContext") && JR.isBool(a3))
            return this.jinit_TransformInfoHttp_3_HashMap_PageContext_boolean(a1, a2, a3)
        if (JR.isA(a1, "HttpServletRequest") && JR.isA(a2, "HashMap") && JR.isA(a3, "PageContext"))
            return this.jinit_TransformInfoHttp_3_HttpServletRequest_HashMap_PageContext(a1, a2, a3)
        if (JR.isA(a1, "HashMap") && JR.isA(a2, "HashMap") && JR.isA(a3, "PageContext"))
            return this.jinit_TransformInfoHttp_3_HashMap_HashMap_PageContext(a1, a2, a3)
        return this.jinit_TransformInfoHttp_3_HashMap_PageContext_boolean(a1, a2, a3)
    }
}


