; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info

class TransformInfoHttpContext extends TransformInfoHttp {
    f_logUtil := JNull

    initFields_TransformInfoHttpContext() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_TransformInfoHttpContext_3(l_databaseHashMap, l_propertiesHashMap, l_pageContext) {
        this.jinit_TransformInfoHttp_3(l_databaseHashMap, l_propertiesHashMap, l_pageContext)
        this.initFields_TransformInfoHttpContext()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Database HashMap: ")
            l_stringBuffer.append_1(l_databaseHashMap.toString_0())
            l_stringBuffer.append_1("`nProperties HashMap: ")
            l_stringBuffer.append_1(l_propertiesHashMap.toString_0())
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        this.setStoreName_1(StringUtil.getInstance_0().f_EMPTY_STRING)
        return this
    }
    jinit_TransformInfoHttpContext_2(l_propertiesHashMap, l_pageContext) {
        this.jinit_TransformInfoHttp_2(l_propertiesHashMap, l_pageContext)
        this.initFields_TransformInfoHttpContext()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Properties HashMap: " . l_propertiesHashMap.toString_0()), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        this.setStoreName_1(StringUtil.getInstance_0().f_EMPTY_STRING)
        return this
    }
    getPath_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(URLGLOBALS.getMainPath_0())
        l_stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().f_XSLPATH)
        l_stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().f_INSTALLPATH)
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
}


