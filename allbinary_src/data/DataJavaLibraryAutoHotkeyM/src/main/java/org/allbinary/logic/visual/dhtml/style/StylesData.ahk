; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.style

class StylesData extends JObject {
    f_NAME := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "StylesData")
            return
        StylesData.f_instance := StylesData().jinit_StylesData_0()
    }

    initFields_StylesData() {
        this.f_NAME := "STYLES_NAME"
    }
    static getInstance_0() {
        return StylesData.f_instance
    }
    jinit_StylesData_0() {
        this.jinit_JObject_0()
        this.initFields_StylesData()
        return this
    }
}


