; Generated Code Do Not Modify
; package org.allbinary.logic.java

class PrimitiveArrayToString extends JObject {

    initFields_PrimitiveArrayToString() {
    }

    jinit_PrimitiveArrayToString_0() {
        this.jinit_JObject_0()
        this.initFields_PrimitiveArrayToString()
        return this
    }
    static toString_1(l_floats) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_index := 0
        jforN66072 := true
        while ((jforN66072 ? (jforN66072 := false, true) : (l_index++, true)) && ((l_index < l_floats.Length))) {
            l_stringBuffer.appendfloat_1(l_floats[l_index + 1])
        }
        return l_stringBuffer.toString_0()
    }
}


