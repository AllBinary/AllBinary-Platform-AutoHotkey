; Generated Code Do Not Modify
; package org.allbinary.logic.communication.http

class AcceptableResponseFactory extends JObject {
    f_HTML := JNull
    f_WML := JNull
    f_VXML := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AcceptableResponseFactory")
            return
        AcceptableResponseFactory.f_instance := AcceptableResponseFactory().jinit_AcceptableResponseFactory_0()
    }

    initFields_AcceptableResponseFactory() {
        this.f_HTML := AcceptableResponse().jinit_AcceptableResponse_3("text/html", "html", 0)
        this.f_WML := AcceptableResponse().jinit_AcceptableResponse_3("text/wml", "wml", 1)
        this.f_VXML := AcceptableResponse().jinit_AcceptableResponse_3("text/vxml", "vxml", 2)
    }

    jinit_AcceptableResponseFactory_0() {
        this.jinit_JObject_0()
        this.initFields_AcceptableResponseFactory()
        return this
    }
    static getInstance_0() {
        return AcceptableResponseFactory.f_instance
    }
}


