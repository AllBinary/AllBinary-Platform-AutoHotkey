; Generated Code Do Not Modify
; package org.allbinary.logic.io

class InputTypeData extends JObject {
    f_NAME := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "InputTypeData")
            return
        InputTypeData.f_instance := InputTypeData().jinit_InputTypeData_0()
    }

    initFields_InputTypeData() {
        this.f_NAME := "INPUT_TYPE_NAME"
    }
    static getInstance_0() {
        return InputTypeData.f_instance
    }
    jinit_InputTypeData_0() {
        this.jinit_JObject_0()
        this.initFields_InputTypeData()
        return this
    }
}


