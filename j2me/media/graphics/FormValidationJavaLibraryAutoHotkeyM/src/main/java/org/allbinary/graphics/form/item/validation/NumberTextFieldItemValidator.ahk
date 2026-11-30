; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item.validation

class NumberTextFieldItemValidator extends ValidatorBase {
    f_textFieldItem := JNull
    f_min := 0
    f_max := 0
    f_maxChars := 0

    initFields_NumberTextFieldItemValidator() {
    }
    jinit_NumberTextFieldItemValidator_4(l_textFieldItem, l_maxChars, l_min, l_max) {
        this.jinit_ValidatorBase_0()
        this.initFields_NumberTextFieldItemValidator()
        this.f_textFieldItem := l_textFieldItem
        this.f_min := l_min
        this.f_max := l_max
        this.f_maxChars := l_maxChars
        return this
    }
    isNumberValid_1(l_value) {
        return BooleanFactory.getInstance_0().f_TRUE
    }
    toNumberVector_1(l_value) {
        return BasicArrayListD().jinit_BasicArrayListD_0()
    }
    isValid_0() {
        l_result := BooleanFactory.getInstance_0().f_TRUE
        l_string := this.f_textFieldItem.getString_0()
        l_textLength := l_string.length_0()
        if (((l_textLength > 0) && (l_textLength < this.f_maxChars))) {
            try {
                JInteger.parseInt_1(this.f_textFieldItem.getString_0())
            } catch Any as jcaughtN74020e {
                jcaughtN74020 := JR.caught(jcaughtN74020e)
                if (JR.instanceOf(jcaughtN74020, "NumberFormatException")) {
                    l_e := jcaughtN74020
                l_result := BooleanFactory.getInstance_0().f_FALSE
                } else {
                    throw jcaughtN74020
                }
            }
        } else {
            if ((l_textLength < 1)) {
                l_result := BooleanFactory.getInstance_0().f_FALSE
            } else if ((l_textLength > this.f_maxChars)) {
                l_result := BooleanFactory.getInstance_0().f_FALSE
            }
        }
        return l_result
    }
    toList_0() {
        l_list := BasicArrayListD().jinit_BasicArrayListD_0()
        l_string := this.f_textFieldItem.getString_0()
        l_textLength := l_string.length_0()
        l_label := this.f_textFieldItem.getLabel_0()
        l_name := l_label.substring_2(0, JR.i32(l_label.length_0() - 2))
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory.getInstance_0()
        l_stringMaker := StringMaker().jinit_StringMaker_0()
        if (((l_textLength > 0) && (l_textLength < this.f_maxChars))) {
            try {
                l_number := l_smallIntegerSingletonFactory.createInstance_1(JInteger.parseInt_1(this.f_textFieldItem.getString_0()))
                if ((l_number.intValue_0() > this.f_min)) {
                    l_stringMaker.delete_2(0, l_stringMaker.length_0())
                    l_list.add_1(l_stringMaker.append_1(l_name).append_1(" is to small").toString_0())
                } else if ((l_number.intValue_0() > this.f_max)) {
                    l_stringMaker.delete_2(0, l_stringMaker.length_0())
                    l_list.add_1(l_stringMaker.append_1(l_name).append_1(" is to large").toString_0())
                }
            } catch Any as jcaughtN74935e {
                jcaughtN74935 := JR.caught(jcaughtN74935e)
                if (JR.instanceOf(jcaughtN74935, "NumberFormatException")) {
                    l_e := jcaughtN74935
                l_stringMaker.delete_2(0, l_stringMaker.length_0())
                l_list.add_1(l_stringMaker.append_1(l_name).append_1(" is not a number").toString_0())
                } else {
                    throw jcaughtN74935
                }
            }
        } else {
            if ((l_textLength < 1)) {
                l_stringMaker.delete_2(0, l_stringMaker.length_0())
                l_list.add_1(l_stringMaker.append_1(l_name).append_1(" is to short").toString_0())
            } else if ((l_textLength > this.f_maxChars)) {
                l_stringMaker.delete_2(0, l_stringMaker.length_0())
                l_list.add_1(l_stringMaker.append_1(l_name).append_1(" is to long").toString_0())
            }
        }
        return l_list
    }
}


