; Generated Code Do Not Modify
; package org.allbinary.logic.control.search

class SearchRequest extends AbContext {
    f_xslFile := JNull
    f_pageName := JNull
    f_contentType := JNull
    f_searchParams := JNull
    f_storeFront := JNull

    initFields_SearchRequest() {
    }
    jinit_SearchRequest_6(l_storeFront, l_searchParams, l_xslFile, l_contentType, l_propertiesHashMap, l_pageContext) {
        this.jinit_AbContext_2(l_propertiesHashMap, l_pageContext)
        this.initFields_SearchRequest()
        this.f_storeFront := l_storeFront
        this.f_searchParams := l_searchParams
        this.f_xslFile := l_xslFile
        this.f_pageName := this.f_pageName
        this.f_contentType := l_contentType
        return this
    }
    setStoreFront_1(l_storeFront) {
        this.f_storeFront := l_storeFront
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
    getStoreFront_0() {
        return this.f_storeFront
    }
    getParams_0() {
        return this.f_searchParams
    }
    getXslFile_0() {
        return this.f_xslFile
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


