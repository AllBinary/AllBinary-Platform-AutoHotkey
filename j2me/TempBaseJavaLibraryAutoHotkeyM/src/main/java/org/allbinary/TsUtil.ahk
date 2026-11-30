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
    compareTo_2(l_a, l_b) {
        return l_a.compareTo_1(l_b)
    }
}


