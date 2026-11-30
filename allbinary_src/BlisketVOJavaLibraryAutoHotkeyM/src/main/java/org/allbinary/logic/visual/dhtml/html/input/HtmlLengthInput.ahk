; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.html.input

class HtmlLengthInput extends HtmlValueInput {
    f_MAXLENGTH := JNull
    f_SIZE_4 := JNull
    f_length := JNull
    f_size_0 := JNull

    initFields_HtmlLengthInput() {
        this.f_MAXLENGTH := "MAXLENGTH"
        this.f_SIZE_4 := "SIZE"
    }
    jinit_HtmlLengthInput_5(l_before, l_type, l_name, l_value, l_after) {
        this.jinit_HtmlValueInput_5(l_before, l_type, l_name, l_value, l_after)
        this.initFields_HtmlLengthInput()
        return this
    }
    setMaxLength_1(l_length) {
        this.Length := JString.newString_1(l_length.toString_0())
        this.addAttribute_2(this.f_MAXLENGTH, this.Length)
    }
    setSize_1(l_size) {
        this.f_size_0 := JString.newString_1(l_size.toString_0())
        this.addAttribute_2(this.f_MAXLENGTH, this.f_size_0)
    }
}


