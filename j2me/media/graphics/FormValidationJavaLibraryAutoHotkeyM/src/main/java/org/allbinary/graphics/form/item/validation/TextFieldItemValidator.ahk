; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item.validation

class TextFieldItemValidator extends ValidatorBase {
    f_textFieldItem := JNull
    f_min := 0
    f_max := 0
    f_allowOnEmpty := false

    initFields_TextFieldItemValidator() {
    }
    jinit_TextFieldItemValidator_4(l_textFieldItem, l_min, l_max, l_allowOnEmpty) {
        this.jinit_ValidatorBase_0()
        this.initFields_TextFieldItemValidator()
        this.f_textFieldItem := l_textFieldItem
        this.f_min := l_min
        this.f_max := l_max
        this.f_allowOnEmpty := l_allowOnEmpty
        return this
    }
    isValid_0() {
        l_booleanFactory := BooleanFactory.getInstance_0()
        l_result := l_booleanFactory.f_TRUE
        l_string := this.f_textFieldItem.getString_0()
        l_textLength := l_string.length_0()
        if (((((l_textLength == 0) && this.f_allowOnEmpty)) || ((l_textLength > this.f_min) && (l_textLength < this.f_max)))) {
        } else {
            if ((l_textLength < this.f_min)) {
                l_result := l_booleanFactory.f_FALSE
            } else if ((l_textLength > this.f_max)) {
                l_result := l_booleanFactory.f_FALSE
            }
        }
        return l_result
    }
    toList_0() {
        l_list := BasicArrayListD().jinit_BasicArrayListD_0()
        l_string := this.f_textFieldItem.getString_0()
        l_textLength := l_string.length_0()
        if (((l_textLength > this.f_min) && (l_textLength < this.f_max))) {
        } else {
            l_label := this.f_textFieldItem.getLabel_0()
            l_name := l_label.substring_2(0, JR.i32(l_label.length_0() - 2))
            if ((l_textLength < this.f_min)) {
                l_list.add_1(StringMaker().jinit_StringMaker_0().append_1(l_name).append_1(" is to short").toString_0())
            } else if ((l_textLength > this.f_max)) {
                l_list.add_1(StringMaker().jinit_StringMaker_0().append_1(l_name).append_1(" is to long").toString_0())
            }
        }
        return l_list
    }
}


