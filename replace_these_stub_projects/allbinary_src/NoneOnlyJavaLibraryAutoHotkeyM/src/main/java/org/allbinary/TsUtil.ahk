; Generated Code Do Not Modify
; package org.allbinary

class TsUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TsUtil")
            return
        TsUtil.f_instance := TsUtil().jinit_TsUtil_0()
    }

    initFields_TsUtil() {
    }

    jinit_TsUtil_0() {
        this.jinit_JObject_0()
        this.initFields_TsUtil()
        return this
    }
    static getInstance_0() {
        return TsUtil.f_instance
    }
    hashCode_1(l_anyType) {
        return l_anyType.hashCode_0()
    }
    waitFor_2(l_any, l_timeoutMillis) {
        l_anyType := l_any
        l_anyType.wait_1(l_timeoutMillis)
    }
    getRecord_2(l_anyType, l_recordId) {
        return JR.newArray(0, 0)
    }
    compareTo_2(l_a, l_b) {
        return l_a.compareTo_1(l_b)
    }
    equalIgnoreCase_2(l_a, l_b) {
        return l_a.equalsIgnoreCase_1(l_b)
    }
    equalsNotstring_2(l_anyType, l_object2) {
        return l_anyType.equals_1(l_object2)
    }
    toNumberFromChar_1(l_value) {
        return l_value
    }
    toNumber_1(l_value) {
        return l_value
    }
    getByteArray_1(l_string) {
        return l_string.getBytes_0()
    }
    isItemListener_1(l_owner) {
        return false
    }
    printAvailableMethods_1(l_anyType) {
    }
    gc_0() {
        System.gc_0()
    }
}


