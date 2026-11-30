; Generated Code Do Not Modify
; package org.allbinary.business.forward

class ForwardData extends JObject {
    f_PAGE := JNull
    f_NAME := JNull
    f_VALUE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ForwardData")
            return
        ForwardData.f_instance := ForwardData().jinit_ForwardData_0()
    }

    initFields_ForwardData() {
        this.f_PAGE := "FORWARD_PAGE"
        this.f_NAME := "FORWARD_NAME"
        this.f_VALUE := "FORWARD_VALUE"
    }
    jinit_ForwardData_0() {
        this.jinit_JObject_0()
        this.initFields_ForwardData()
        return this
    }
    static getInstance_0() {
        return ForwardData.f_instance
    }
}


