; Generated Code Do Not Modify
; package org.allbinary.logic.control.search

class SearchParams extends JObject {
    f_columnsAndSearchValues := JNull
    f_order := JNull
    f_sortBy := JNull
    f_listLength := JNull
    f_startPage := JNull
    f_endPage := JNull

    initFields_SearchParams() {
    }
    jinit_SearchParams_1(l_request) {
        this.jinit_JObject_0()
        this.initFields_SearchParams()
        this.f_columnsAndSearchValues := StdUtil.getInstance_0().createHashMap_0()
        this.setLength_1(l_request.getParameter_1(SearchData.f_LENGTH))
        this.setOrder_1(l_request.getParameter_1(SearchData.f_ORDER))
        l_page := l_request.getParameter_1(SearchData.f_PAGE)
        this.setStartPage_1(l_page)
        this.setEndPage_1(l_page)
        this.setSortBy_1(l_request.getParameter_1(SearchData.f_SORTBY))
        l_index := 0
        l_columnName := l_request.getParameter_1((SearchData.f_COLUMNNAME . "[0]"))
        l_columnValue := l_request.getParameter_1((SearchData.f_COLUMNVALUE . "[0]"))
        while ((l_columnName != JNull)) {
            this.add_2(l_columnName, l_columnValue)
            l_index++
            l_columnName := l_request.getParameter_1((((SearchData.f_COLUMNNAME . "[") . JR.str(l_index)) . "]"))
            l_columnValue := l_request.getParameter_1((((SearchData.f_COLUMNVALUE . "[") . JR.str(l_index)) . "]"))
        }
        return this
    }
    add_2(l_column, l_value) {
        this.f_columnsAndSearchValues.put_2(l_column, l_value)
    }
    setOrder_1(l_value) {
        this.f_order := l_value
    }
    setSortBy_1(l_value) {
        this.f_sortBy := l_value
    }
    setLength_1(l_value) {
        this.f_listLength := l_value
    }
    setStartPage_1(l_value) {
        this.f_startPage := l_value
    }
    setEndPage_1(l_value) {
        this.f_endPage := l_value
    }
    get_0() {
        return this.f_columnsAndSearchValues
    }
    getOrder_0() {
        return this.f_order
    }
    getSortBy_0() {
        return this.f_sortBy
    }
    getLength_0() {
        return this.f_listLength
    }
    getLengthInt_0() {
        if ((this.f_listLength != JNull)) {
            return this.f_listLength
        } else {
            return 0
        }
    }
    getStartPage_0() {
        return this.f_startPage
    }
    getEndPage_0() {
        return this.f_endPage
    }
    getStartPageInt_0() {
        if ((this.f_startPage != JNull)) {
            return this.f_startPage
        } else {
            return 0
        }
    }
    getEndPageInt_0() {
        if ((this.f_endPage != JNull)) {
            return this.f_endPage
        } else {
            return 0
        }
    }
    getParamsNode_1(l_document) {
        l_paramsNode := ModDomHelper.createNameValueNodes_3(l_document, SearchData.f_PARAMS, SearchData.f_PARAMS)
        l_paramsNode.appendChild_1(this.getFieldsNode_1(l_document))
        l_paramsNode.appendChild_1(this.getOrderNode_1(l_document))
        l_paramsNode.appendChild_1(this.getSortByNode_1(l_document))
        l_paramsNode.appendChild_1(this.getLengthNode_1(l_document))
        return l_paramsNode
    }
    getFieldsNode_1(l_document) {
        l_fieldsNode := ModDomHelper.createNameValueNodes_3(l_document, SearchData.f_FIELDS, this.f_columnsAndSearchValues.size_0().toString_0())
        l_set := this.f_columnsAndSearchValues.keySet_0()
        l_searchValueArray := l_set.toArray_0()
        l_size := l_searchValueArray.Length
        l_index := 0
        jforN70892 := true
        while ((jforN70892 ? (jforN70892 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_key := l_searchValueArray[l_index + 1]
            l_searchValue := this.f_columnsAndSearchValues.get_1(l_key)
            l_fieldsNode.appendChild_1(ModDomHelper.createNameValueNodes_4(l_document, SearchData.f_FIELD, l_key, ToDomHelper.convertNull_1(l_searchValue)))
        }
        return l_fieldsNode
    }
    getOrderNode_1(l_document) {
        return ModDomHelper.createNameValueNodes_3(l_document, SearchData.f_ORDER, ToDomHelper.convertNull_1(this.getOrder_0()))
    }
    getSortByNode_1(l_document) {
        return ModDomHelper.createNameValueNodes_3(l_document, SearchData.f_SORTBY, ToDomHelper.convertNull_1(this.getSortBy_0()))
    }
    getLengthNode_1(l_document) {
        return ModDomHelper.createNameValueNodes_3(l_document, SearchData.f_LENGTH, ToDomHelper.convertNull_1(this.getLength_0()))
    }
}


