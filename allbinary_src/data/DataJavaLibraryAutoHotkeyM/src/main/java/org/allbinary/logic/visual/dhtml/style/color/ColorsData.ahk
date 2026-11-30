; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.style.color

class ColorsData extends JObject {
    f_NAME := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ColorsData")
            return
        ColorsData.f_instance := ColorsData().jinit_ColorsData_0()
    }

    initFields_ColorsData() {
        this.f_NAME := "COLORS_NAME"
    }
    static getInstance_0() {
        return ColorsData.f_instance
    }
    jinit_ColorsData_0() {
        this.jinit_JObject_0()
        this.initFields_ColorsData()
        return this
    }
}


