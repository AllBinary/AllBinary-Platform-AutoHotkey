; Generated Code Do Not Modify
; package org.allbinary.logic.control.sort

class StringComparator extends JObject {
    static jinterfaces := " Comparator "

    initFields_StringComparator() {
    }
    jinit_StringComparator_0() {
        this.jinit_JObject_0()
        this.initFields_StringComparator()
        return this
    }
    compare_2(l_anyType, l_object2) {
        l_string := l_anyType
        l_string2 := l_object2
        return l_string.compareTo_1(l_string2)
    }
}


