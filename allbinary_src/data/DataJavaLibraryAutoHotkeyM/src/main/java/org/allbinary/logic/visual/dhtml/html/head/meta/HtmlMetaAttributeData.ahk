; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.html.head.meta

class HtmlMetaAttributeData extends JObject {
    f_id := 0
    f_name := JNull

    initFields_HtmlMetaAttributeData() {
    }
    jinit_HtmlMetaAttributeData_2(l_id, l_value) {
        this.jinit_JObject_0()
        this.initFields_HtmlMetaAttributeData()
        this.f_name := l_value
        this.f_id := l_id
        return this
    }
    equals_1(l_htmlMetaAttributeData) {
        if ((JR.eq(l_htmlMetaAttributeData.f_id, this.f_id))) {
            return true
        } else {
            return false
        }
    }
    toString_0() {
        return this.f_name
    }
}


