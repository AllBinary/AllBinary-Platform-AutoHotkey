; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.html.head.meta

class HtmlMetaAttributesData extends JObject {
    f_NAME_VALUE := JNull
    f_HTTP_EQUIV_VALUE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "HtmlMetaAttributesData")
            return
        HtmlMetaAttributesData.f_instance := HtmlMetaAttributesData().jinit_HtmlMetaAttributesData_0()
    }

    initFields_HtmlMetaAttributesData() {
        this.f_NAME_VALUE := "name"
        this.f_HTTP_EQUIV_VALUE := "http-equiv"
    }
    static getInstance_0() {
        return HtmlMetaAttributesData.f_instance
    }
    jinit_HtmlMetaAttributesData_0() {
        this.jinit_JObject_0()
        this.initFields_HtmlMetaAttributesData()
        return this
    }
}


