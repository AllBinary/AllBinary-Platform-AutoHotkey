; Generated Code Do Not Modify
; package org.allbinary.business.quoterequest

class QuoteRequestData extends JObject {
    f_ID := JNull
    f_PROJECT_INFO := JNull
    f_CUSTOMER_COMMENTS := JNull
    f_BUDGET := JNull
    f_TIMEFRAME := JNull
    f_COMMENTS := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "QuoteRequestData")
            return
        QuoteRequestData.f_instance := QuoteRequestData().jinit_QuoteRequestData_0()
    }

    initFields_QuoteRequestData() {
        this.f_ID := "QUOTEREQUEST_ID"
        this.f_PROJECT_INFO := "QUOTEREQUEST_PROJECT_INFO"
        this.f_CUSTOMER_COMMENTS := "QUOTEREQUEST_CUSTOMER_COMMENTS"
        this.f_BUDGET := "QUOTEREQUEST_BUDGET"
        this.f_TIMEFRAME := "QUOTEREQUEST_TIMEFRAME"
        this.f_COMMENTS := "QUOTEREQUEST_COMMENTS"
    }
    static getInstance_0() {
        return QuoteRequestData.f_instance
    }
    jinit_QuoteRequestData_0() {
        this.jinit_JObject_0()
        this.initFields_QuoteRequestData()
        return this
    }
}


