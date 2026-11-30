; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.style.css

class CssElementData extends JObject {
    f_NAME := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CssElementData")
            return
        CssElementData.f_instance := CssElementData().jinit_CssElementData_0()
    }

    initFields_CssElementData() {
        this.f_NAME := "CSS_ELEMENT_NAME"
    }
    static getInstance_0() {
        return CssElementData.f_instance
    }
    jinit_CssElementData_0() {
        this.jinit_JObject_0()
        this.initFields_CssElementData()
        return this
    }
}


