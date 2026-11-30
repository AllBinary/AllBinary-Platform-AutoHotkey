; Generated Code Do Not Modify
; package org.allbinary.logic.io

class InputOutputTypeData extends JObject {
    f_NAME := JNull
    f_FILE := JNull
    f_RESPONSE := JNull
    f_DB := JNull
    f_JSP := JNull
    f_JSP_FRAGMENT := JNull
    f_PHP := JNull
    f_ASP := JNull
    f_PL := JNull
    f_DEFAULT := JNull
    f_DEFAULT_FRAGMENT := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "InputOutputTypeData")
            return
        InputOutputTypeData.f_instance := InputOutputTypeData().jinit_InputOutputTypeData_0()
    }

    initFields_InputOutputTypeData() {
        this.f_NAME := "INPUT_OUTPUT_TYPE_NAME"
        this.f_FILE := "INPUT_OUTPUT_TYPE_FILE"
        this.f_RESPONSE := "INPUT_OUTPUT_TYPE_RESPONSE"
        this.f_DB := "INPUT_OUTPUT_TYPE_DB"
        this.f_JSP := "jsp"
        this.f_JSP_FRAGMENT := "jspf"
        this.f_PHP := "php"
        this.f_ASP := "asp"
        this.f_PL := "pl"
        this.f_DEFAULT := this.f_JSP
        this.f_DEFAULT_FRAGMENT := this.f_JSP_FRAGMENT
    }
    static getInstance_0() {
        return InputOutputTypeData.f_instance
    }
    jinit_InputOutputTypeData_0() {
        this.jinit_JObject_0()
        this.initFields_InputOutputTypeData()
        return this
    }
}


