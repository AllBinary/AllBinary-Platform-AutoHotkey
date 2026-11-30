; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.html.head.meta

class HtmlMetaAttributeDataFactory extends JObject {
    f_NAME := JNull
    f_HTTP_EQUIV := JNull
    f_CONTENT := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "HtmlMetaAttributeDataFactory")
            return
        HtmlMetaAttributeDataFactory.f_instance := HtmlMetaAttributeDataFactory().jinit_HtmlMetaAttributeDataFactory_0()
    }

    initFields_HtmlMetaAttributeDataFactory() {
        this.f_NAME := HtmlMetaAttributeData().jinit_HtmlMetaAttributeData_2(0, "HTMLMETA_ATTRIBUTE_NAME")
        this.f_HTTP_EQUIV := HtmlMetaAttributeData().jinit_HtmlMetaAttributeData_2(1, "HTMLMETA_ATTRIBUTE_HTTPEQUIV")
        this.f_CONTENT := HtmlMetaAttributeData().jinit_HtmlMetaAttributeData_2(2, "HTMLMETA_ATTRIBUTE_CONTENT")
    }
    static getInstance_0() {
        return HtmlMetaAttributeDataFactory.f_instance
    }
    jinit_HtmlMetaAttributeDataFactory_0() {
        this.jinit_JObject_0()
        this.initFields_HtmlMetaAttributeDataFactory()
        return this
    }
}


