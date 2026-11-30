; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.style

class StyleData extends JObject {
    f_NAME := JNull
    f_NAMEMAXLEN := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "StyleData")
            return
        StyleData.f_instance := StyleData().jinit_StyleData_0()
    }

    initFields_StyleData() {
        this.f_NAME := "STYLE_NAME"
        this.f_NAMEMAXLEN := 255
    }
    static getInstance_0() {
        return StyleData.f_instance
    }
    jinit_StyleData_0() {
        this.jinit_JObject_0()
        this.initFields_StyleData()
        return this
    }
}


