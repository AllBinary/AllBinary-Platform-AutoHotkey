; Generated Code Do Not Modify
; package org.allbinary.logic.string

class StringUtil extends JObject {
    f_INIT_STRING := JNull
    f_NULL_STRING := JNull
    f_EMPTY_STRING := JNull
    f_ONE_EMPTY_STRING_ARRAY := JNull
    f_ONE_EMPTY_STRING_ARRAY_OF_ARRAYS := JNull
    f_stringArray := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "StringUtil")
            return
        StringUtil.f_instance := StringUtil().jinit_StringUtil_0()
    }

    initFields_StringUtil() {
        this.f_INIT_STRING := JString.newString_1("")
        this.f_NULL_STRING := "null"
        this.f_EMPTY_STRING := ""
        this.f_ONE_EMPTY_STRING_ARRAY := [this.f_EMPTY_STRING]
        this.f_ONE_EMPTY_STRING_ARRAY_OF_ARRAYS := JR.newArray2(0, 0, JNull)
        this.f_stringArray := JR.newArray(0, JNull)
    }
    static getInstance_0() {
        return StringUtil.f_instance
    }
    jinit_StringUtil_0() {
        this.jinit_JObject_0()
        this.initFields_StringUtil()
        return this
    }
    getNonNull_1(l_string) {
        return l_string
    }
    getArrayInstance_0() {
        return this.f_stringArray
    }
    count_2(l_string, l_aChar) {
        l_count := 0
        l_size := l_string.length_0()
        l_index := 0
        jforN66899 := true
        while ((jforN66899 ? (jforN66899 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            if ((l_string.charAt_1(l_index) == l_aChar)) {
                l_count++
            }
        }
        return l_count
    }
    toString_1(l_anyType) {
        if ((l_anyType != JNull)) {
            return l_anyType.toString_0()
        } else {
            return this.f_NULL_STRING
        }
    }
}


