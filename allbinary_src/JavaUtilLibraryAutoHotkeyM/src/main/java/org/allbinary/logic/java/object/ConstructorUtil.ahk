; Generated Code Do Not Modify
; package org.allbinary.logic.java.anyType

class ConstructorUtil extends JObject {

    initFields_ConstructorUtil() {
    }
    jinit_ConstructorUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ConstructorUtil()
        return this
    }
    static viewAll_2(l_myClass, l_lineBreak) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_constructor := l_myClass.getConstructors_0()
        l_stringBuffer.append_1("Constructors: ")
        l_stringBuffer.append_1(l_lineBreak)
        l_index := 0
        jforN66848 := true
        while ((jforN66848 ? (jforN66848 := false, true) : (l_index++, true)) && ((l_index < l_constructor.Length))) {
            l_stringBuffer.append_1(ConstructorUtil.view_2(l_constructor[l_index + 1], l_lineBreak))
        }
        return l_stringBuffer.toString_0()
    }
    static view_2(l_constructor, l_lineBreak) {
        if ((l_constructor != JNull)) {
            l_commonSeps := CommonSeps.getInstance_0()
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(l_constructor.getName_0())
            l_classes := l_constructor.getParameterTypes_0()
            l_index := 0
            jforN67328 := true
            while ((jforN67328 ? (jforN67328 := false, true) : (l_index++, true)) && ((l_index < l_classes.Length))) {
                l_stringBuffer.append_1(l_commonSeps.f_SPACE)
                l_stringBuffer.append_1(l_classes[l_index + 1].getName_0())
                l_stringBuffer.append_1(l_commonSeps.f_COLON)
                l_stringBuffer.appendint_1(l_index)
            }
            l_stringBuffer.append_1(l_lineBreak)
            return l_stringBuffer.toString_0()
        } else {
            return "Constructor Null"
        }
    }
}


