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
    longBitsToDouble_1(l_bits) {
        return Double.longBitsToDouble_1(l_bits)
    }
    intBitsToFloat_1(l_bits) {
        return JFloat.intBitsToFloat_1(l_bits)
    }
    hashCode_1(l_anyType) {
        return l_anyType.hashCode_0()
    }
    waitFor_2(l_any, l_timeoutMillis) {
        l_anyType := l_any
        l_anyType.wait_1(l_timeoutMillis)
    }
    getRecord_2(l_anyType, l_recordId) {
        l_recordStore := l_anyType
        l_data := JNull
        if (true) {
            l_data := JR.newArray(l_recordStore.getRecordSize_1(l_recordId), 0)
            l_recordStore.getRecord_3(l_recordId, l_data, 0)
        }
        return ((l_data.Length < 1) ? NullUtil.getInstance_0().f_NULL_BYTE_ARRAY : l_data)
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
    getClassClassLoader_1(l_anyType) {
        return JR.getClass(l_anyType).getClassLoader_0()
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
        if (JR.instanceOf(l_owner, "Form")) {
            return true
        } else {
            return false
        }
    }
    gc_0() {
        System.gc_0()
    }
}


