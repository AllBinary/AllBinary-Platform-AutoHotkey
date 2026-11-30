; Generated Code Do Not Modify
; package org.allbinary.logic.math

class PrimitiveLongSingleton extends JObject {
    f_UNK := JNull
    f_NUMBER_ARRAY := JNull
    f_NUMBER_CHAR_ARRAY := JNull
    f_NUMBER_CHAR_ARRAYS := JNull
    f_ZERO := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PrimitiveLongSingleton")
            return
        PrimitiveLongSingleton.f_instance := PrimitiveLongSingleton().jinit_PrimitiveLongSingleton_0()
    }

    initFields_PrimitiveLongSingleton() {
        this.f_UNK := [85, 110, 107]
        this.f_NUMBER_ARRAY := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
        this.f_NUMBER_CHAR_ARRAY := [48, 49, 50, 51, 52, 53, 54, 55, 56, 57]
        this.f_NUMBER_CHAR_ARRAYS := [[48], [49], [50], [51], [52], [53], [54], [55], [56], [57]]
        this.f_ZERO := [this.f_NUMBER_CHAR_ARRAY[1]]
    }

    jinit_PrimitiveLongSingleton_0() {
        this.jinit_JObject_0()
        this.initFields_PrimitiveLongSingleton()
        return this
    }
    static getInstance_0() {
        return PrimitiveLongSingleton.f_instance
    }
    getNumberFromChar_1(l_numberAsChar) {
        l_size := this.f_NUMBER_CHAR_ARRAY.Length
        l_index := 0
        jforN66722 := true
        while ((jforN66722 ? (jforN66722 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            if ((this.f_NUMBER_CHAR_ARRAY[l_index + 1] == l_numberAsChar)) {
                return this.f_NUMBER_ARRAY[l_index + 1]
            }
        }
        throw JR.throwable(Exception().jinit_Exception_1(StringMaker().jinit_StringMaker_0().append_1("numberAsChar was not in array: ").appendchar_1(l_numberAsChar).toString_0()))
    }
}


