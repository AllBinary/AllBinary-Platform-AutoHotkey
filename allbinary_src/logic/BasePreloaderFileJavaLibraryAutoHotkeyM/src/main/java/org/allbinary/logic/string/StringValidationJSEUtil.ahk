; Generated Code Do Not Modify
; package org.allbinary.logic.string

class StringValidationJSEUtil extends JObject {

    initFields_StringValidationJSEUtil() {
    }
    jinit_StringValidationJSEUtil_0() {
        this.jinit_JObject_0()
        this.initFields_StringValidationJSEUtil()
        return this
    }
    static isBlank_1(l_string) {
        l_len := l_string.length_0()
        l_i := 0
        jforN66173 := true
        while ((jforN66173 ? (jforN66173 := false, true) : (l_i++, true)) && ((l_i < l_len))) {
            l_c := l_string.charAt_1(l_i)
            if ((JR.eq(Character.isWhitespace_1(l_c), false))) {
                return false
            }
        }
        return true
    }
}


