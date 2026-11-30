; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.html.input

class HtmlRadioInput extends HtmlValueInput {
    f_CHECKED := JNull

    initFields_HtmlRadioInput() {
        this.f_CHECKED := "checked"
    }
    jinit_HtmlRadioInput_4(l_before, l_name, l_value, l_after) {
        this.jinit_HtmlValueInput_5(l_before, HtmlInputData.getInstance_0().f_RADIO, l_name, l_value, l_after)
        this.initFields_HtmlRadioInput()
        return this
    }
    setSelected_0() {
        super.addAttribute_2(this.f_CHECKED, BooleanFactory.getInstance_0().f_TRUE_STRING)
    }
}


