; Generated Code Do Not Modify
; package org.allbinary.logic.java.array

class IntArrayUtil extends JObject {

    initFields_IntArrayUtil() {
    }
    jinit_IntArrayUtil_0() {
        this.jinit_JObject_0()
        this.initFields_IntArrayUtil()
        return this
    }
    static toString_1_intA(l_array) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_index := 0
        jforN66104 := true
        while ((jforN66104 ? (jforN66104 := false, true) : (l_index++, true)) && ((l_index < l_array.Length))) {
            l_stringBuffer.appendint_1(l_array[l_index + 1])
            if ((l_index < l_array.Length)) {
                l_stringBuffer.append_1(", ")
            }
        }
        return l_stringBuffer.toString_0()
    }
    static toString_1_intAA(l_array) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_index := 0
        jforN66411 := true
        while ((jforN66411 ? (jforN66411 := false, true) : (l_index++, true)) && ((l_index < l_array.Length))) {
            l_stringBuffer.append_1("{")
            l_index2 := 0
            jforN66446 := true
            while ((jforN66446 ? (jforN66446 := false, true) : (l_index2++, true)) && ((l_index2 < l_array[l_index + 1].Length))) {
                l_stringBuffer.appendint_1(JR.d2i(l_array[l_index + 1][l_index2 + 1]))
                if ((l_index2 < JR.i32(l_array[l_index + 1].Length - 1))) {
                    l_stringBuffer.append_1(", ")
                }
            }
            l_stringBuffer.append_1("}")
            if ((l_index < JR.i32(l_array.Length - 1))) {
                l_stringBuffer.append_1(", `n")
            }
        }
        return l_stringBuffer.toString_0()
    }
    static toString_1_intAAA(l_array) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_index := 0
        jforN66980 := true
        while ((jforN66980 ? (jforN66980 := false, true) : (l_index++, true)) && ((l_index < l_array.Length))) {
            l_stringBuffer.append_1("{")
            l_index2 := 0
            jforN67015 := true
            while ((jforN67015 ? (jforN67015 := false, true) : (l_index2++, true)) && ((l_index2 < l_array[l_index + 1].Length))) {
                l_stringBuffer.append_1("{")
                l_index3 := 0
                jforN67050 := true
                while ((jforN67050 ? (jforN67050 := false, true) : (l_index3++, true)) && ((l_index3 < l_array[l_index + 1][l_index2 + 1].Length))) {
                    l_stringBuffer.appendint_1(JR.d2i(l_array[l_index + 1][l_index2 + 1][l_index3 + 1]))
                    if ((l_index3 < JR.i32(l_array[l_index + 1][l_index2 + 1].Length - 1))) {
                        l_stringBuffer.append_1(", ")
                    }
                }
                l_stringBuffer.append_1("}")
                if ((l_index2 < JR.i32(l_array[l_index + 1].Length - 1))) {
                    l_stringBuffer.append_1(", ")
                }
            }
            l_stringBuffer.append_1("}")
            if ((l_index < JR.i32(l_array.Length - 1))) {
                l_stringBuffer.append_1(", `n")
            }
        }
        return l_stringBuffer.toString_0()
    }
    static toString_1(a1) {
        if (JR.isArr(a1))
            return this.toString_1_intA(a1)
        if (JR.isArr(a1))
            return this.toString_1_intAA(a1)
        if (JR.isArr(a1))
            return this.toString_1_intAAA(a1)
        return this.toString_1_intA(a1)
    }
}


