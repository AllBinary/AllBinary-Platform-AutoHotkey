; Generated Code Do Not Modify
; package org.allbinary.logic.java.number

class LongUtil extends JObject {

    initFields_LongUtil() {
    }
    jinit_LongUtil_0() {
        this.jinit_JObject_0()
        this.initFields_LongUtil()
        return this
    }
    static fillIn_1(l_end) {
        l_frameStringBuffer := StringMaker().jinit_StringMaker_0()
        if ((l_frameStringBuffer.length_0() < LongData.f_MAX_LONG_LENGTH)) {
            l_commonPhoneStrings := CommonPhoneStrings.getInstance_0()
            l_size := JR.i32(LongData.f_MAX_LONG_LENGTH - l_frameStringBuffer.length_0())
            l_index := 0
            jforN66406 := true
            while ((jforN66406 ? (jforN66406 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_frameStringBuffer.append_1(l_commonPhoneStrings.f_ZERO)
            }
        }
        l_frameStringBuffer.append_1(l_end)
        return l_frameStringBuffer.toString_0()
    }
}


