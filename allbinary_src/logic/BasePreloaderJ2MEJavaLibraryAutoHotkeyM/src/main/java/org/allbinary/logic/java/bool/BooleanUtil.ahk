; Generated Code Do Not Modify
; package org.allbinary.logic.java.bool

class BooleanUtil extends JObject {
    f_tsUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BooleanUtil")
            return
        BooleanUtil.f_instance := BooleanUtil().jinit_BooleanUtil_0()
    }

    initFields_BooleanUtil() {
        this.f_tsUtil := TsUtil.getInstance_0()
    }
    static getInstance_0() {
        return BooleanUtil.f_instance
    }
    jinit_BooleanUtil_0() {
        this.jinit_JObject_0()
        this.initFields_BooleanUtil()
        return this
    }
    getFromString_1(l_booleanString) {
        l_stringValidationUtil := StringValidationUtil.getInstance_0()
        l_booleanFactory := BooleanFactory.getInstance_0()
        if (l_stringValidationUtil.isEmpty_1(l_booleanString)) {
            return false
        }
        l_booleanStringLowerCase := l_booleanString.toLowerCase_0()
        if ((this.f_tsUtil.compareTo_2(l_booleanStringLowerCase, l_booleanFactory.f_TRUE_STRING) == 0)) {
            return true
        } else if ((this.f_tsUtil.compareTo_2(l_booleanStringLowerCase, l_booleanFactory.f_FALSE_STRING) == 0)) {
            return false
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Invalid booleanString - Must be true or false"))
        }
    }
    isStringBoolean_1(l_booleanString) {
        l_booleanFactory := BooleanFactory.getInstance_0()
        l_booleanStringLowerCase := l_booleanString.toLowerCase_0()
        if (((l_booleanStringLowerCase.compareTo_1(l_booleanFactory.f_TRUE_STRING) == 0) || (l_booleanStringLowerCase.compareTo_1(l_booleanFactory.f_FALSE_STRING) == 0))) {
            return true
        }
        return false
    }
    toStringFromBooleanArray_1(l_booleanArray) {
        l_stringMaker := StringMaker().jinit_StringMaker_0()
        l_size := l_booleanArray.Length
        l_index := 0
        jforN67545 := true
        while ((jforN67545 ? (jforN67545 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_stringMaker.appendboolean_1(l_booleanArray[l_index + 1])
        }
        return l_stringMaker.toString_0()
    }
}


