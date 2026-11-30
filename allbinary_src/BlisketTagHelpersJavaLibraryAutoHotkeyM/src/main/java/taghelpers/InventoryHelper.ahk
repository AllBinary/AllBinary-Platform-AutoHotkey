; Generated Code Do Not Modify
; package taghelpers

class InventoryHelper extends TagHelper {
    f_logUtil := JNull
    f_basicItemData := JNull
    f_weblisketSession := JNull
    f_response := JNull
    f_request := JNull
    f_streetAddress := JNull
    f_id := JNull
    f_searchRequest := JNull

    initFields_InventoryHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_basicItemData := BasicItemData.getInstance_0()
    }
    jinit_InventoryHelper_2(l_propertiesHashMap, l_pageContext) {
        this.jinit_TagHelper_0()
        this.initFields_InventoryHelper()
        this.f_response := l_pageContext.getResponse_0()
        this.f_request := l_pageContext.getRequest_0()
        l_storeName := l_propertiesHashMap.get_1(StoreFrontData.getInstance_0().f_NAME)
        l_xslFile := l_propertiesHashMap.get_1(TransformInfoData.getInstance_0().f_TEMPLATEFILENAME)
        if ((l_storeName != JNull)) {
            l_storeFrontInterface := StoreFrontFactory.getInstance_1(l_storeName)
            l_contentType := AcceptableResponseGenerator.getInstance_0().get_1(this.f_request)
            l_searchParams := SearchParams().jinit_SearchParams_1(this.f_request)
            this.f_searchRequest := SearchRequest().jinit_SearchRequest_6(l_storeFrontInterface, l_searchParams, l_xslFile, l_contentType, l_propertiesHashMap, l_pageContext)
        }
        this.getFormData_0()
        return this
    }
    getFormData_0() {
        this.f_id := this.f_request.getParameter_1(this.f_basicItemData.f_ID)
    }
    viewSummary_0() {
        try {
            l_inventoryViewSearchInterface := InventoryViewFactory.getInstance_1(this.f_searchRequest)
            l_result := l_inventoryViewSearchInterface.getProduct_1(this.f_id)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3("Successfull Inventory View Summary", this, "viewSummary()")
            }
            return l_result
        } catch Any as jcaughtN73069e {
            jcaughtN73069 := JR.caught(jcaughtN73069e)
            if (JR.instanceOf(jcaughtN73069, "Exception")) {
                l_e := jcaughtN73069
            l_error := "Failed to View Summary"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "viewSummary()", l_e)
            }
            return ((((l_error . "<br>") . "Exception: ") . JR.str(l_e)) . "<br>")
            } else {
                throw jcaughtN73069
            }
        }
    }
    search_0() {
        try {
            l_stringUtil := StringUtil.getInstance_0()
            l_keywords := this.f_searchRequest.getParams_0().get_0().get_1(this.f_basicItemData.f_KEYWORDS)
            if (((l_keywords == JNull) || (l_keywords.compareTo_1(l_stringUtil.f_EMPTY_STRING) == 0))) {
                return "Please enter a keyword in the search field above the Search button."
            }
            l_inventoryViewSearchInterface := InventoryViewFactory.getInstance_1(this.f_searchRequest)
            l_result := l_inventoryViewSearchInterface.searchSingleDynamicPage_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3("Successful Inventory Dynamic Search", this, "searchSingleDynamicPage()")
            }
            return l_result
        } catch Any as jcaughtN73572e {
            jcaughtN73572 := JR.caught(jcaughtN73572e)
            if (JR.instanceOf(jcaughtN73572, "Exception")) {
                l_e := jcaughtN73572
            l_error := "Failed to search Inventory by keyword"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "searchSingleDynamicPage()", l_e)
            }
            return ((((l_error . "<br>") . "Exception: ") . JR.str(l_e)) . "<br>")
            } else {
                throw jcaughtN73572
            }
        }
    }
}


