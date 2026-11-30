; Generated Code Do Not Modify
; package org.allbinary.logic.string

class StringMaker extends JObject {
    f_charArray := JNull
    f_currentLength := 0

    initFields_StringMaker() {
    }
    jinit_StringMaker_0() {
        this.jinit_JObject_0()
        this.initFields_StringMaker()
        this.f_charArray := JR.newArray(20, 0)
        return this
    }
    append_1(l_string) {
        l_stringLength := l_string.length_0()
        this.ensureCapacity_1(JR.i32(this.f_currentLength + l_stringLength))
        l_string.getChars_4(0, l_stringLength, this.f_charArray, this.f_currentLength)
        this.f_currentLength := JR.i32(this.f_currentLength + l_stringLength)
        return this
    }
    appendchar_1(l_c) {
        this.ensureCapacity_1(JR.i32(this.f_currentLength + 1))
        this.f_charArray[(this.f_currentLength++) + 1] := l_c
        return this
    }
    appendCharArray_3(l_charArray, l_start, l_end) {
        this.ensureCapacity_1(JR.i32(this.f_currentLength + (JR.i32(l_end - l_start))))
        l_index := l_start
        jforN67319 := true
        while ((jforN67319 ? (jforN67319 := false, true) : (l_index++, true)) && ((l_index < l_end))) {
            this.f_charArray[(this.f_currentLength++) + 1] := l_charArray[l_index + 1]
        }
        return this
    }
    appendbyte_1(l_b) {
        this.append_1(JInteger.toString_1(l_b))
        return this
    }
    appendshort_1(l_b) {
        this.append_1(JInteger.toString_1(l_b))
        return this
    }
    appendint_1(l_i) {
        this.append_1(JInteger.toString_1(l_i))
        return this
    }
    appendlong_1(l_l) {
        this.append_1(Long.toString_1(l_l))
        return this
    }
    appendfloat_1(l_f) {
        this.append_1(JFloat.toString_1(l_f))
        return this
    }
    appendboolean_1(l_bool) {
        if (l_bool) {
            this.ensureCapacity_1(JR.i32(this.f_currentLength + 4))
            this.f_charArray[(this.f_currentLength++) + 1] := 116
            this.f_charArray[(this.f_currentLength++) + 1] := 114
            this.f_charArray[(this.f_currentLength++) + 1] := 117
            this.f_charArray[(this.f_currentLength++) + 1] := 101
        } else {
            this.ensureCapacity_1(JR.i32(this.f_currentLength + 5))
            this.f_charArray[(this.f_currentLength++) + 1] := 102
            this.f_charArray[(this.f_currentLength++) + 1] := 97
            this.f_charArray[(this.f_currentLength++) + 1] := 108
            this.f_charArray[(this.f_currentLength++) + 1] := 115
            this.f_charArray[(this.f_currentLength++) + 1] := 101
        }
        return this
    }
    ensureCapacity_1(l_minSize) {
        l_oldCapacity := this.f_charArray.Length
        if ((l_minSize > l_oldCapacity)) {
            l_newCapacity := JR.i32(l_oldCapacity * 3)
            if ((l_newCapacity < l_minSize)) {
                l_newCapacity := l_minSize
            }
            l_copy := JR.newArray(l_newCapacity, 0)
            l_min := this.min_2(this.f_charArray.Length, l_newCapacity)
            System.arraycopy_5(this.f_charArray, 0, l_copy, 0, l_min)
            this.f_charArray := l_copy
        }
    }
    min_2(l_value, l_value2) {
        return (((l_value <= l_value2)) ? l_value : l_value2)
    }
    delete_2(l_start, l_end) {
        this.f_currentLength := JR.i32(this.f_currentLength - (JR.i32(l_end - l_start)))
        return this
    }
    length_0() {
        return this.f_currentLength
    }
    toString_0() {
        return JString.newString_3(this.f_charArray, 0, this.f_currentLength)
    }
}


