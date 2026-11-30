; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.style.color

class ColorData extends JObject {
    f_NAME := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ColorData")
            return
        ColorData.f_instance := ColorData().jinit_ColorData_0()
    }

    initFields_ColorData() {
        this.f_NAME := "COLOR_NAME"
    }
    static getInstance_0() {
        return ColorData.f_instance
    }
    jinit_ColorData_0() {
        this.jinit_JObject_0()
        this.initFields_ColorData()
        return this
    }
}


