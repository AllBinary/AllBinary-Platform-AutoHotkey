; Generated Code Do Not Modify
; package org.allbinary.logic.communication.http

class HttpData extends JObject {
    f_EQUALS := JNull
    f_PARAM_SEP := JNull
    f_URL_PARAM_SEP := JNull
    f_URL_LABEL := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "HttpData")
            return
        HttpData.f_instance := HttpData().jinit_HttpData_0()
    }

    initFields_HttpData() {
        this.f_URL_LABEL := "Url: "
    }
    static getInstance_0() {
        return HttpData.f_instance
    }
    jinit_HttpData_0() {
        this.jinit_JObject_0()
        this.initFields_HttpData()
        l_commonSeps := CommonSeps.getInstance_0()
        this.f_EQUALS := l_commonSeps.f_EQUALS
        this.f_PARAM_SEP := l_commonSeps.f_AMPERSAND
        this.f_URL_PARAM_SEP := l_commonSeps.f_QUESTION
        return this
    }
}


