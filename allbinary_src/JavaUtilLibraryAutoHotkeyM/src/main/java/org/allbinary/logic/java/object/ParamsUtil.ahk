; Generated Code Do Not Modify
; package org.allbinary.logic.java.anyType

class ParamsUtil extends JObject {

    initFields_ParamsUtil() {
    }
    jinit_ParamsUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ParamsUtil()
        return this
    }
    static viewParams_1(l_params) {
        if ((l_params != JNull)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_index := 0
            jforN66555 := true
            while ((jforN66555 ? (jforN66555 := false, true) : (l_index++, true)) && ((l_index < l_params.Length))) {
                l_stringBuffer.append_1(" ")
                l_stringBuffer.append_1(l_params[l_index + 1].getName_0())
            }
            return l_stringBuffer.toString_0()
        } else {
            return "Params Null"
        }
    }
}


