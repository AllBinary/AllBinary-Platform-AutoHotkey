; Generated Code Do Not Modify
; package org.allbinary.logic.java.anyType.clazz

class ClassUtil extends JObject {

    initFields_ClassUtil() {
    }
    jinit_ClassUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ClassUtil()
        return this
    }
    static viewAll_2_Any_String(l_anyType, l_lineBreak) {
        if ((l_anyType != JNull)) {
            return ClassUtil.viewAll_2(JR.getClass(l_anyType), l_lineBreak)
        } else {
            return "Object Null"
        }
    }
    static viewAll_2_Class_String(l_myClass, l_lineBreak) {
        if ((l_myClass != JNull)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_classes := l_myClass.getClasses_0()
            l_stringBuffer.append_1(l_lineBreak)
            l_stringBuffer.append_1("Class: ")
            l_stringBuffer.append_1(l_myClass.getName_0())
            l_stringBuffer.append_1(" uses ")
            l_stringBuffer.appendint_1(l_classes.Length)
            l_stringBuffer.append_1(" other classes")
            l_stringBuffer.append_1(l_lineBreak)
            l_stringBuffer.append_1(l_lineBreak)
            l_stringBuffer.append_1("Classes: ")
            l_stringBuffer.append_1(l_lineBreak)
            l_index := 0
            jforN67268 := true
            while ((jforN67268 ? (jforN67268 := false, true) : (l_index++, true)) && ((l_index < l_classes.Length))) {
                l_stringBuffer.append_1("Class: ")
                l_stringBuffer.append_1(l_classes[l_index + 1].getName_0())
                l_stringBuffer.append_1(l_lineBreak)
            }
            l_stringBuffer.append_1(InterfaceUtil.viewAll_2(l_myClass, l_lineBreak))
            l_stringBuffer.append_1(l_lineBreak)
            l_stringBuffer.append_1(ConstructorUtil.viewAll_2(l_myClass, l_lineBreak))
            l_stringBuffer.append_1(l_lineBreak)
            l_stringBuffer.append_1(MethodUtil.viewAll_2(l_myClass, l_lineBreak))
            return l_stringBuffer.toString_0()
        } else {
            return "Class Null"
        }
    }
    static viewAll_2(a1, a2) {
        if (JR.isA(a1, "JClass") && JR.isStr(a2))
            return this.viewAll_2_Class_String(a1, a2)
        if (JR.isStr(a2))
            return this.viewAll_2_Any_String(a1, a2)
        return this.viewAll_2_Class_String(a1, a2)
    }
}


