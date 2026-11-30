; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info

class TransformInfoHttpSearch extends TransformInfoHttp {

    initFields_TransformInfoHttpSearch() {
    }
    jinit_TransformInfoHttpSearch_1(l_searchRequest) {
        this.jinit_TransformInfoHttp_2(l_searchRequest.getPropertiesHashMap_0(), l_searchRequest.getPageContext_0())
        this.initFields_TransformInfoHttpSearch()
        if ((l_searchRequest.getStoreFront_0().getName_0() != JNull)) {
            this.setStoreName_1(l_searchRequest.getStoreFront_0().getName_0())
        } else {
            this.setStoreName_1(StringUtil.getInstance_0().f_EMPTY_STRING)
        }
        l_dataFileName := l_searchRequest.getXslFile_0()
        this.setTemplateFile_1(l_dataFileName)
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
}


