; Generated Code Do Not Modify
; package org.allbinary.logic.math.permutations

class ComparableObject extends JObject {
    static jinterfaces := " Comparable "

    initFields_ComparableObject() {
    }

    jinit_ComparableObject_0() {
        this.jinit_JObject_0()
        this.initFields_ComparableObject()
        return this
    }
    compareTo_1(l_anyType) {
        if ((TsUtil.getInstance_0().hashCode_1(this) < TsUtil.getInstance_0().hashCode_1(l_anyType))) {
            return JR.i32(-(1))
        } else if ((TsUtil.getInstance_0().hashCode_1(this) > TsUtil.getInstance_0().hashCode_1(l_anyType))) {
            return 1
        }
        return 0
    }
}


