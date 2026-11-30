; Generated Code Do Not Modify
; package org.allbinary.business.error

class ErrorData extends JObject {
    f_NAME := JNull
    f_TEXT := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ErrorData")
            return
        ErrorData.f_instance := ErrorData().jinit_ErrorData_0()
    }

    initFields_ErrorData() {
        this.f_NAME := "ERROR_NAME"
        this.f_TEXT := "ERROR_TEXT"
    }
    static getInstance_0() {
        return ErrorData.f_instance
    }
    jinit_ErrorData_0() {
        this.jinit_JObject_0()
        this.initFields_ErrorData()
        return this
    }
}


