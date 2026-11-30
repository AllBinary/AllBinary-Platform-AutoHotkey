; Generated Code Do Not Modify
; package org.allbinary.logic.visual.theme

class ThemesData extends JObject {
    f_NAME := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ThemesData")
            return
        ThemesData.f_instance := ThemesData().jinit_ThemesData_0()
    }

    initFields_ThemesData() {
        this.f_NAME := "THEMES_NAME"
    }
    static getInstance_0() {
        return ThemesData.f_instance
    }
    jinit_ThemesData_0() {
        this.jinit_JObject_0()
        this.initFields_ThemesData()
        return this
    }
}


