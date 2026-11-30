; Generated Code Do Not Modify
; package org.allbinary.logic.java.anyType

class InterfaceUtil extends JObject {

    initFields_InterfaceUtil() {
    }
    jinit_InterfaceUtil_0() {
        this.jinit_JObject_0()
        this.initFields_InterfaceUtil()
        return this
    }
    static viewAll_2(l_myClass, l_lineBreak) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_interfaces := l_myClass.getInterfaces_0()
        l_stringBuffer.append_1(l_lineBreak)
        l_stringBuffer.append_1("Interfaces: ")
        l_stringBuffer.append_1(l_lineBreak)
        l_index := 0
        jforN66872 := true
        while ((jforN66872 ? (jforN66872 := false, true) : (l_index++, true)) && ((l_index < l_interfaces.Length))) {
            l_stringBuffer.append_1("Interface: ")
            l_stringBuffer.append_1(l_interfaces[l_index + 1].getName_0())
            l_stringBuffer.append_1(l_lineBreak)
        }
        return l_stringBuffer.toString_0()
    }
    static getClass_2(l_interfaceName, l_interfaces) {
        if ((((l_interfaceName != JNull) && (l_interfaces != JNull)) && (l_interfaces.Length > 0))) {
            l_index := 0
            jforN67244 := true
            while ((jforN67244 ? (jforN67244 := false, true) : (l_index++, true)) && ((l_index < l_interfaces.Length))) {
                if ((l_interfaces[l_index + 1].getName_0().indexOf_1(l_interfaceName) >= 0)) {
                    return l_interfaces[l_index + 1]
                }
            }
        }
        return JNull
    }
    static isImplemented_2_Class_Any(l_clazz, l_anyType) {
        l_classes := JR.getClass(l_anyType).getInterfaces_0()
        l_index := 0
        jforN67574 := true
        while ((jforN67574 ? (jforN67574 := false, true) : (l_index++, true)) && ((l_index < l_classes.Length))) {
            if ((l_clazz.getName_0().compareTo_1(l_classes[l_index + 1].getName_0()) == 0)) {
                return true
            }
        }
        return false
    }
    static isImplemented_2_String_Any(l_className, l_anyType) {
        l_classes := JR.getClass(l_anyType).getInterfaces_0()
        l_index := 0
        jforN67864 := true
        while ((jforN67864 ? (jforN67864 := false, true) : (l_index++, true)) && ((l_index < l_classes.Length))) {
            if ((l_classes[l_index + 1].getName_0().indexOf_1(l_className) == 0)) {
                return true
            }
        }
        return false
    }
    static isImplementedView_2(l_clazz, l_anyType) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_classes := JR.getClass(l_anyType).getInterfaces_0()
        l_stringBuffer.append_1("isImplementedView: `n")
        l_index := 0
        jforN68219 := true
        while ((jforN68219 ? (jforN68219 := false, true) : (l_index++, true)) && ((l_index < l_classes.Length))) {
            l_stringBuffer.append_1(l_clazz.getName_0())
            l_stringBuffer.append_1(" should be = ")
            l_stringBuffer.append_1(l_classes[l_index + 1].getName_0())
            l_stringBuffer.append_1(l_classes[l_index + 1].getName_0())
            l_stringBuffer.append_1(CommonSeps.getInstance_0().f_NEW_LINE)
        }
        return l_stringBuffer.toString_0()
    }
    static isImplemented_2(a1, a2) {
        if (JR.isStr(a1))
            return this.isImplemented_2_String_Any(a1, a2)
        if (JR.isA(a1, "JClass"))
            return this.isImplemented_2_Class_Any(a1, a2)
        return this.isImplemented_2_String_Any(a1, a2)
    }
}


