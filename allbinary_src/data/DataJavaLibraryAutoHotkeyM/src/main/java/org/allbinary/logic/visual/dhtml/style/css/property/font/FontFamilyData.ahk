; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.style.css.property.font

class FontFamilyData extends JObject {
    f_NAME := JNull
    f_VALUE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "FontFamilyData")
            return
        FontFamilyData.f_instance := FontFamilyData().jinit_FontFamilyData_0()
    }

    initFields_FontFamilyData() {
        this.f_NAME := "FONT_FAMILY_NAME"
        this.f_VALUE := "font-family"
    }
    static getInstance_0() {
        return FontFamilyData.f_instance
    }
    jinit_FontFamilyData_0() {
        this.jinit_JObject_0()
        this.initFields_FontFamilyData()
        return this
    }
}


