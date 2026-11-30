; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info

class TransformInfoHttpStore extends TransformInfoHttp {
    static jinterfaces := " TransformInfoHttpStoreInterface "
    f_logUtil := JNull

    initFields_TransformInfoHttpStore() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_TransformInfoHttpStore_2(l_propertiesHashMap, l_pageContext) {
        this.jinit_TransformInfoHttp_3(l_propertiesHashMap, l_pageContext, true)
        this.initFields_TransformInfoHttpStore()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Properties HashMap: " . l_propertiesHashMap.toString_0()), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    jinit_TransformInfoHttpStore_3_HashMap_HashMap_PageContext(l_databaseHashMap, l_propertiesHashMap, l_pageContext) {
        this.jinit_TransformInfoHttp_3(l_databaseHashMap, l_propertiesHashMap, l_pageContext)
        this.initFields_TransformInfoHttpStore()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Database HashMap: ")
            l_stringBuffer.append_1(l_databaseHashMap.toString_0())
            l_stringBuffer.append_1("`nProperties HashMap: ")
            l_stringBuffer.append_1(l_propertiesHashMap.toString_0())
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "Constructor(HashMap, HashMap , PageContext)")
        }
        this.setStoreName_1(l_databaseHashMap.get_1(StoreFrontData.getInstance_0().f_NAME))
        return this
    }
    jinit_TransformInfoHttpStore_3_StoreFrontInterface_HashMap_PageContext(l_storeFrontInterface, l_propertiesHashMap, l_pageContext) {
        this.jinit_TransformInfoHttp_2(l_propertiesHashMap, l_pageContext)
        this.initFields_TransformInfoHttpStore()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Properties HashMap: " . l_propertiesHashMap.toString_0()), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        this.setStoreName_1(l_storeFrontInterface.getName_0())
        return this
    }
    getPath_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(URLGLOBALS.getMainPath_0())
        l_stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().f_XSLPATH)
        l_stringBuffer.append_1(this.getStoreName_0())
        l_stringBuffer.append_1(AbPathData.getInstance_0().f_SEPARATOR)
        return l_stringBuffer.toString_0()
    }
    getTemplateFilePath_0() {
        return AbPath().jinit_AbPath_2(this.getPath_0(), this.getTemplateFile_0())
    }
    getObjectConfigFilePath_0() {
        return AbPath().jinit_AbPath_2(this.getPath_0(), this.getObjectConfigFile_0())
    }
    getDataFilePath_0() {
        return AbPath().jinit_AbPath_2(this.getPath_0(), this.getDataFile_0())
    }
    setStoreName_1(l_value) {
        super.setStoreName_1(l_value)
    }
    getStoreName_0() {
        return super.getStoreName_0()
    }
    jinit_TransformInfoHttpStore_3(a1, a2, a3) {
        if (JR.isA(a1, "HashMap") && JR.isA(a2, "HashMap") && JR.isA(a3, "PageContext"))
            return this.jinit_TransformInfoHttpStore_3_HashMap_HashMap_PageContext(a1, a2, a3)
        if (JR.isA(a1, "StoreFrontInterface") && JR.isA(a2, "HashMap") && JR.isA(a3, "PageContext"))
            return this.jinit_TransformInfoHttpStore_3_StoreFrontInterface_HashMap_PageContext(a1, a2, a3)
        return this.jinit_TransformInfoHttpStore_3_HashMap_HashMap_PageContext(a1, a2, a3)
    }
}


