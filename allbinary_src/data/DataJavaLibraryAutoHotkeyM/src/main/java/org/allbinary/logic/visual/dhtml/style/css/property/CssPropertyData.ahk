; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.style.css.property

class CssPropertyData extends JObject {
    f_NAME := JNull
    f_VALUES := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CssPropertyData")
            return
        CssPropertyData.f_instance := CssPropertyData().jinit_CssPropertyData_0()
    }

    initFields_CssPropertyData() {
        this.f_NAME := "CSS_PROPERTY_NAME"
        this.f_VALUES := "CSS_PROPERTY_VALUES"
    }
    static getInstance_0() {
        return CssPropertyData.f_instance
    }
    jinit_CssPropertyData_0() {
        this.jinit_JObject_0()
        this.initFields_CssPropertyData()
        return this
    }
}


