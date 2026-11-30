; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.style.css.property.color.background

class BackgroundColorData extends JObject {
    f_VALUE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BackgroundColorData")
            return
        BackgroundColorData.f_instance := BackgroundColorData().jinit_BackgroundColorData_0()
    }

    initFields_BackgroundColorData() {
        this.f_VALUE := "background-color"
    }
    static getInstance_0() {
        return BackgroundColorData.f_instance
    }
    jinit_BackgroundColorData_0() {
        this.jinit_JObject_0()
        this.initFields_BackgroundColorData()
        return this
    }
}


