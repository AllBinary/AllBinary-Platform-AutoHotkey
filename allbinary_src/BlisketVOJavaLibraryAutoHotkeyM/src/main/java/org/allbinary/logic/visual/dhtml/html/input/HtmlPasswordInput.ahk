; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.html.input

class HtmlPasswordInput extends HtmlLengthInput {

    initFields_HtmlPasswordInput() {
    }
    jinit_HtmlPasswordInput_4(l_before, l_name, l_value, l_after) {
        this.jinit_HtmlLengthInput_5(l_before, HtmlInputData.getInstance_0().f_PASSWORD, l_name, l_value, l_after)
        this.initFields_HtmlPasswordInput()
        this.setSize_1(32)
        this.setMaxLength_1(128)
        return this
    }
}


