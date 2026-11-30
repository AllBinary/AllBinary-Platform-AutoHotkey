; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.template.customizer.widgets.title

class TitleData extends JObject {
    f_NAME := JNull
    f_TEXT := JNull
    f_VIEWNAMEKEY := JNull
    f_MAXLEN := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TitleData")
            return
        TitleData.f_instance := TitleData().jinit_TitleData_0()
    }

    initFields_TitleData() {
        this.f_NAME := "TITLE_NAME"
        this.f_TEXT := "TITLE_TEXT"
        this.f_VIEWNAMEKEY := "Title"
        this.f_MAXLEN := 255
    }
    static getInstance_0() {
        return TitleData.f_instance
    }
    jinit_TitleData_0() {
        this.jinit_JObject_0()
        this.initFields_TitleData()
        return this
    }
}


