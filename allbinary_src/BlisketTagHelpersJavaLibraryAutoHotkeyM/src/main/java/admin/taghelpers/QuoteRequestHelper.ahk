; Generated Code Do Not Modify
; package admin.taghelpers

class QuoteRequestHelper extends ModifyTable {
    f_logUtil := JNull
    f_weblisketSession := JNull
    f_storeFrontInterface := JNull
    f_quoteRequest := JNull

    initFields_QuoteRequestHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_QuoteRequestHelper_2(l_hashMap, l_pageContext) {
        this.jinit_ModifyTable_0()
        this.initFields_QuoteRequestHelper()
        l_request := l_pageContext.getRequest_0()
        this.f_weblisketSession := WeblisketSession().jinit_WeblisketSession_2(l_hashMap, l_pageContext)
        this.f_quoteRequest := QuoteRequest().jinit_QuoteRequest_2(this.f_weblisketSession.getUserName_0(), l_request)
        l_storeName := l_hashMap.get_1(StoreFrontData.getInstance_0().f_NAME)
        if ((l_storeName != JNull)) {
            this.f_storeFrontInterface := StoreFrontFactory.getInstance_1(l_storeName)
        }
        return this
    }
    isValid_0() {
        return this.f_quoteRequest.isValid_0()
    }
    validationInfo_0() {
        return this.f_quoteRequest.validationInfo_0()
    }
    insert_0() {
        try {
            l_values := this.f_quoteRequest.toVector_0()
            QuoteRequestEntityFactory.getInstance_0().getQuoteRequestEntityInstance_0().insert_1(l_values)
            l_success := "New QuoteRequest Successfully added to the QuoteRequest Table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "add()")
            }
            return l_success
        } catch Any as jcaughtN72191e {
            jcaughtN72191 := JR.caught(jcaughtN72191e)
            if (JR.instanceOf(jcaughtN72191, "Exception")) {
                l_e := jcaughtN72191
            l_error := "Failed to add QuoteRequest"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "add()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN72191
            }
        }
    }
    update_0() {
        try {
            l_values := this.f_quoteRequest.toHashMap_0()
            QuoteRequestEntityFactory.getInstance_0().getQuoteRequestEntityInstance_0().update_2(this.f_quoteRequest.getUserName_0(), l_values)
            l_success := "New QuoteRequest Successfully updated"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "update()")
            }
            return l_success
        } catch Any as jcaughtN72668e {
            jcaughtN72668 := JR.caught(jcaughtN72668e)
            if (JR.instanceOf(jcaughtN72668, "Exception")) {
                l_e := jcaughtN72668
            l_error := "Failed to update QuoteRequest"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "update()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN72668
            }
        }
    }
    delete_0() {
        return this.f_commonStrings.f_NOT_IMPLEMENTED
    }
}


