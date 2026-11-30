; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.html.head.meta

class HtmlMetaAttributeValuesData extends JObject {
    f_ABSTRACT := JNull
    f_DESCRIPTION := JNull
    f_KEYWORDS := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "HtmlMetaAttributeValuesData")
            return
        HtmlMetaAttributeValuesData.f_instance := HtmlMetaAttributeValuesData().jinit_HtmlMetaAttributeValuesData_0()
    }

    initFields_HtmlMetaAttributeValuesData() {
        this.f_ABSTRACT := "abstract"
        this.f_DESCRIPTION := "description"
        this.f_KEYWORDS := "keywords"
    }
    static getInstance_0() {
        return HtmlMetaAttributeValuesData.f_instance
    }
    jinit_HtmlMetaAttributeValuesData_0() {
        this.jinit_JObject_0()
        this.initFields_HtmlMetaAttributeValuesData()
        return this
    }
}


