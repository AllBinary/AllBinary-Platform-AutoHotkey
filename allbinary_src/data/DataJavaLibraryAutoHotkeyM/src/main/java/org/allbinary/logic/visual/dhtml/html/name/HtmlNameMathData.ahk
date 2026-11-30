; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.html.name

class HtmlNameMathData extends JObject {
    f_EQUALS := JNull
    f_PLUS := JNull
    f_MINUS := JNull
    f_DIVIDE := JNull
    f_MULTIPLY := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "HtmlNameMathData")
            return
        HtmlNameMathData.f_instance := HtmlNameMathData().jinit_HtmlNameMathData_0()
    }

    initFields_HtmlNameMathData() {
        this.f_EQUALS := "_EQUALS_"
        this.f_PLUS := "_PLUS_"
        this.f_MINUS := "_MINUS_"
        this.f_DIVIDE := "_DIVIDE_"
        this.f_MULTIPLY := "_MULTIPLY_"
    }
    static getInstance_0() {
        return HtmlNameMathData.f_instance
    }
    jinit_HtmlNameMathData_0() {
        this.jinit_JObject_0()
        this.initFields_HtmlNameMathData()
        return this
    }
}


