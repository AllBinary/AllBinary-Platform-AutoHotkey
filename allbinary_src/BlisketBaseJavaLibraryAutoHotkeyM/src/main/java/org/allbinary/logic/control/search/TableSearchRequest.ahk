; Generated Code Do Not Modify
; package org.allbinary.logic.control.search

class TableSearchRequest extends JObject {
    f_xslFile := JNull
    f_pageName := JNull
    f_contentType := JNull
    f_keywords := JNull
    f_searchParams := JNull

    initFields_TableSearchRequest() {
    }
    jinit_TableSearchRequest_4(l_keywords, l_searchParams, l_xslFile, l_contentType) {
        this.jinit_JObject_0()
        this.initFields_TableSearchRequest()
        this.f_keywords := l_keywords
        this.f_searchParams := l_searchParams
        this.f_xslFile := l_xslFile
        this.f_pageName := this.f_pageName
        this.f_contentType := l_contentType
        return this
    }
    setKeywords_1(l_value) {
        this.f_keywords := l_value
    }
    setParams_1(l_searchParams) {
        this.f_searchParams := l_searchParams
    }
    setXslFile_1(l_value) {
        this.f_xslFile := l_value
    }
    setFileBaseName_1(l_value) {
        this.f_pageName := l_value
    }
    setContentType_1(l_value) {
        this.f_contentType := l_value
    }
    getKeywords_0() {
        return this.f_keywords
    }
    getParams_0() {
        return this.f_searchParams
    }
    getXslFile_0() {
        l_path := ((URLGLOBALS.getMainPath_0() . FREEBLISKET_PATH_GLOBALS.getInstance_0().f_XSLPATH) . this.f_xslFile)
        return l_path
    }
    getFileBaseName_0() {
        return this.f_pageName
    }
    getContentType_0() {
        return this.f_contentType
    }
    getFileBaseNameNode_1(l_document) {
        return ModDomHelper.createNameValueNodes_3(l_document, SearchData.f_FILENAME, this.getFileBaseName_0())
    }
}


