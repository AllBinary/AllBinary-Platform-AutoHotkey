; Generated Code Do Not Modify
; package org.allbinary.logic.io

class OutputTypeData extends JObject {
    f_NAME := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OutputTypeData")
            return
        OutputTypeData.f_instance := OutputTypeData().jinit_OutputTypeData_0()
    }

    initFields_OutputTypeData() {
        this.f_NAME := "OUTPUT_TYPE_NAME"
    }
    jinit_OutputTypeData_0() {
        this.jinit_JObject_0()
        this.initFields_OutputTypeData()
        return this
    }
    static getInstance_0() {
        return OutputTypeData.f_instance
    }
}


