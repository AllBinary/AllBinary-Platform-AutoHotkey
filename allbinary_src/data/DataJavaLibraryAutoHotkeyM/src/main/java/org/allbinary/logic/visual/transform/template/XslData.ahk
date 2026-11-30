; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.template

class XslData extends JObject {
    f_NAME := JNull
    f_ROOT_IMPORT_URI := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "XslData")
            return
        XslData.f_instance := XslData().jinit_XslData_0()
    }

    initFields_XslData() {
        this.f_NAME := "XSL_NAME"
        this.f_ROOT_IMPORT_URI := "ROOT_IMPORT_URI"
    }
    static getInstance_0() {
        return XslData.f_instance
    }
    jinit_XslData_0() {
        this.jinit_JObject_0()
        this.initFields_XslData()
        return this
    }
}


