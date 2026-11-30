; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.html.head.meta

class HtmlMetaData extends JObject {
    f_NAME := JNull
    f_LABEL := JNull
    f_VALUE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "HtmlMetaData")
            return
        HtmlMetaData.f_instance := HtmlMetaData().jinit_HtmlMetaData_0()
    }

    initFields_HtmlMetaData() {
        this.f_NAME := "HTMLMETA_NAME"
        this.f_LABEL := "HTMLMETA_LABEL"
        this.f_VALUE := "meta"
    }
    jinit_HtmlMetaData_0() {
        this.jinit_JObject_0()
        this.initFields_HtmlMetaData()
        return this
    }
    static getInstance_0() {
        return HtmlMetaData.f_instance
    }
}


