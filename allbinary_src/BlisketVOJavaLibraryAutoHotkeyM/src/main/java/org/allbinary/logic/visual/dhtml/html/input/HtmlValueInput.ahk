; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.html.input

class HtmlValueInput extends HtmlInput {
    f_value_0 := JNull
    f_VALUE_5 := JNull

    initFields_HtmlValueInput() {
        this.f_VALUE_5 := "VALUE"
    }
    jinit_HtmlValueInput_5(l_before, l_type, l_name, l_value, l_after) {
        this.jinit_HtmlInput_4(l_before, l_type, l_name, l_after)
        this.initFields_HtmlValueInput()
        l_stringUtil := StringUtil.getInstance_0()
        this.f_value_0 := l_stringUtil.f_EMPTY_STRING
        this.addAttribute_2(this.f_VALUE_5, l_value)
        return this
    }
}


