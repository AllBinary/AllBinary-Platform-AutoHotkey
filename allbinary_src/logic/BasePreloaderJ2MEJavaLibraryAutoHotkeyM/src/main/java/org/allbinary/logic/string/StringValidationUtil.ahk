; Generated Code Do Not Modify
; package org.allbinary.logic.string

class StringValidationUtil extends JObject {
    f_stringUtil := JNull
    f_tsUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "StringValidationUtil")
            return
        StringValidationUtil.f_instance := StringValidationUtil().jinit_StringValidationUtil_0()
    }

    initFields_StringValidationUtil() {
        this.f_stringUtil := StringUtil.getInstance_0()
        this.f_tsUtil := TsUtil.getInstance_0()
    }
    static getInstance_0() {
        return StringValidationUtil.f_instance
    }
    jinit_StringValidationUtil_0() {
        this.jinit_JObject_0()
        this.initFields_StringValidationUtil()
        return this
    }
    containsSpaces_1(l_value) {
        if ((l_value.indexOf_1(JR.charString(32)) >= 0)) {
            return true
        }
        return false
    }
    isNumber_1(l_value) {
        l_numberOfDecimalPoints := 0
        l_index := 0
        jforN66533 := true
        while ((jforN66533 ? (jforN66533 := false, true) : (l_index++, true)) && ((l_index < l_value.length_0()))) {
            l_digit := l_value.charAt_1(l_index)
            if (((!this.isNumberFromChar_1(l_digit)) && (l_digit != 46))) {
                return false
            }
            if ((l_digit == 46)) {
                l_numberOfDecimalPoints++
                if ((l_numberOfDecimalPoints > 1)) {
                    return false
                }
            }
        }
        return true
    }
    isNumberFromChar_1(l_digit) {
        if (((((((((((l_digit != 48) && (l_digit != 49)) && (l_digit != 50)) && (l_digit != 51)) && (l_digit != 52)) && (l_digit != 53)) && (l_digit != 54)) && (l_digit != 55)) && (l_digit != 56)) && (l_digit != 57))) {
            return false
        }
        return true
    }
    isValidRequired_3(l_value, l_min, l_max) {
        if (((l_value.length_0() < l_min) || (l_value.length_0() > l_max))) {
            return false
        }
        return true
    }
    isValidRequiredNumber_3(l_value, l_min, l_max) {
        if (((this.isEmpty_1(l_value) || (l_value.length_0() < l_min)) || (l_value.length_0() > l_max))) {
            return false
        }
        if ((!this.isNumber_1(l_value))) {
            return false
        }
        return true
    }
    isValidNotRequired_3(l_value, l_min, l_max) {
        if ((l_value.length_0() > 0)) {
            if (((l_value.length_0() < l_min) || (l_value.length_0() > l_max))) {
                return false
            }
        }
        return true
    }
    isValidNotRequiredNumber_3(l_value, l_min, l_max) {
        if ((l_value.length_0() > 0)) {
            if ((((this.f_tsUtil.compareTo_2(l_value, this.f_stringUtil.f_NULL_STRING) == 0) || (l_value.length_0() < l_min)) || (l_value.length_0() > l_max))) {
                return false
            }
            if ((!this.isNumber_1(l_value))) {
                return false
            }
        }
        return true
    }
    isEmpty_1(l_string) {
        if (((this.f_tsUtil.compareTo_2(l_string, this.f_stringUtil.f_NULL_STRING) != 0) && (this.f_tsUtil.compareTo_2(l_string, this.f_stringUtil.f_EMPTY_STRING) != 0))) {
            return false
        } else {
            return true
        }
    }
}


