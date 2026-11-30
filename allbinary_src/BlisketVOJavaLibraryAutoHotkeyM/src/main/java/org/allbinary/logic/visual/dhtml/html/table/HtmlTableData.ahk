; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.html.table

class HtmlTableData extends JObject {
    f_LEFT := JNull
    f_RIGHT := JNull
    f_NONE := JNull
    f_TOP := JNull
    f_BOTTOM := JNull
    f_TOPBOT := JNull
    f_SIDES := JNull
    f_ALL := JNull
    f_BORDERED := JNull
    f_BASIC := JNull
    f_ROWS := JNull
    f_FRAMES := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "HtmlTableData")
            return
        HtmlTableData.f_instance := HtmlTableData().jinit_HtmlTableData_0()
    }

    initFields_HtmlTableData() {
        this.f_LEFT := CommonStrings.getInstance_0().f_LEFT
        this.f_RIGHT := CommonStrings.getInstance_0().f_RIGHT
        this.f_NONE := "none"
        this.f_TOP := "top"
        this.f_BOTTOM := "bottom"
        this.f_TOPBOT := "topbot"
        this.f_SIDES := "sides"
        this.f_ALL := "all"
        this.f_BORDERED := "border"
        this.f_BASIC := "basic"
        this.f_ROWS := "rows"
        this.f_FRAMES := [this.f_NONE, this.f_TOP, this.f_BOTTOM, this.f_TOPBOT, this.f_SIDES, this.f_ALL, this.f_BORDERED]
    }

    jinit_HtmlTableData_0() {
        this.jinit_JObject_0()
        this.initFields_HtmlTableData()
        return this
    }
    static getInstance_0() {
        return HtmlTableData.f_instance
    }
}


