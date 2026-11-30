; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.html

class HtmlTag extends JObject {
    f_otherAttributes := JNull

    initFields_HtmlTag() {
    }
    jinit_HtmlTag_0() {
        this.jinit_JObject_0()
        this.initFields_HtmlTag()
        this.f_otherAttributes := StdUtil.getInstance_0().createHashMap_0()
        return this
    }
    addAttribute_2(l_key, l_value) {
        this.f_otherAttributes.put_2(l_key, l_value)
    }
}


