; Generated Code Do Not Modify
; package org.allbinary.logic.visual.theme

class ThemeData extends JObject {
    f_NAME := JNull
    f_PATH := JNull
    f_PREVIEW_IMAGE_NAME := JNull
    f_PREVIEW_IMAGE_PATH := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ThemeData")
            return
        ThemeData.f_instance := ThemeData().jinit_ThemeData_0()
    }

    initFields_ThemeData() {
        this.f_NAME := "THEME_NAME"
        this.f_PATH := "THEME_PATH"
        this.f_PREVIEW_IMAGE_NAME := "THEME_PREVIEW_IMAGE_NAME"
        this.f_PREVIEW_IMAGE_PATH := "THEME_PREVIEW_IMAGE_PATH"
    }
    static getInstance_0() {
        return ThemeData.f_instance
    }
    jinit_ThemeData_0() {
        this.jinit_JObject_0()
        this.initFields_ThemeData()
        return this
    }
}


