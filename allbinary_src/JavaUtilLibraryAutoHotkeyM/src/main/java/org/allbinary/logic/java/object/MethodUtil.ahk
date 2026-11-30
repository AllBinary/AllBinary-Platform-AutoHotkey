; Generated Code Do Not Modify
; package org.allbinary.logic.java.anyType

class MethodUtil extends JObject {

    initFields_MethodUtil() {
    }
    jinit_MethodUtil_0() {
        this.jinit_JObject_0()
        this.initFields_MethodUtil()
        return this
    }
    static viewAll_2(l_myClass, l_lineBreak) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_method := l_myClass.getMethods_0()
        l_stringBuffer.append_1("Methods: ")
        l_stringBuffer.append_1(l_lineBreak)
        l_index := 0
        jforN67157 := true
        while ((jforN67157 ? (jforN67157 := false, true) : (l_index++, true)) && ((l_index < l_method.Length))) {
            l_stringBuffer.append_1(l_method[l_index + 1].getReturnType_0().getName_0())
            l_stringBuffer.append_1(" ")
            l_stringBuffer.append_1(l_method[l_index + 1].getName_0())
            l_stringBuffer.append_1("(")
            ParamsUtil.viewParams_1(l_method[l_index + 1].getParameterTypes_0())
            l_stringBuffer.append_1(")")
            l_stringBuffer.append_1(l_lineBreak)
        }
        return l_stringBuffer.toString_0()
    }
}


