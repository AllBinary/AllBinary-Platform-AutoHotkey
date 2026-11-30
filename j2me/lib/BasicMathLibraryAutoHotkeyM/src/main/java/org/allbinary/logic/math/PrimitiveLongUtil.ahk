; Generated Code Do Not Modify
; package org.allbinary.logic.math

class PrimitiveLongUtil extends JObject {
    f_logUtil := JNull
    f_powerOfTen := 0
    f_maxValue := 0
    f_maxDigits := 0
    f_charArray := JNull
    f_currentTotalDigits := 0
    f_primitiveLongSingleton := JNull

    initFields_PrimitiveLongUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_primitiveLongSingleton := PrimitiveLongSingleton.getInstance_0()
    }
    static createPowerOfTen_1(l_powerOfTen) {
        l_primitiveLongUtil := PrimitiveLongUtil().jinit_PrimitiveLongUtil_2(l_powerOfTen, NullUtil.getInstance_0().f_NULL_OBJECT)
        if ((Mod(l_powerOfTen, 10) != 0)) {
            l_logUtil := LogUtil.getInstance_0()
            l_commonStrings := CommonStrings.getInstance_0()
            l_logUtil.put_4(l_commonStrings.f_EXCEPTION, l_primitiveLongUtil, l_commonStrings.f_CONSTRUCTOR, Exception().jinit_Exception_1("Max must be power of 10"))
        }
        return l_primitiveLongUtil
    }
    jinit_PrimitiveLongUtil_2(l_powerOfTen, l_unused) {
        this.jinit_JObject_0()
        this.initFields_PrimitiveLongUtil()
        this.f_maxDigits := MathUtil.getInstance_0().getTotalDigits_1(l_powerOfTen)
        this.f_powerOfTen := l_powerOfTen
        this.f_maxValue := JR.i32((JR.i32(l_powerOfTen * 10)) - 1)
        this.f_charArray := JR.newArray(this.f_maxDigits, 0)
        return this
    }
    getCharArray_1(l_value) {
        if ((l_value < 10)) {
            this.setCurrentTotalDigits_1(1)
            return this.f_primitiveLongSingleton.f_NUMBER_CHAR_ARRAYS[l_value + 1]
        }
        if ((l_value > this.f_maxValue)) {
            this.setCurrentTotalDigits_1(3)
            return this.f_primitiveLongSingleton.f_UNK
        }
        l_index := 0
        l_div := this.f_powerOfTen
        l_lastValue := 0
        while ((l_div >= 1)) {
            l_digit := JR.idiv((JR.i32(l_value - l_lastValue)), l_div)
            if (((l_digit >= 0) && (l_digit < 10))) {
                if (((l_digit == 0) && (l_index == 0))) {
                } else {
                    this.f_charArray[(l_index++) + 1] := this.f_primitiveLongSingleton.f_NUMBER_CHAR_ARRAY[l_digit + 1]
                }
                l_lastValue := JR.i32(l_lastValue + JR.i32(l_digit * l_div))
            }
            l_div := JR.idiv(l_div, 10)
        }
        this.setCurrentTotalDigits_1(l_index)
        return this.f_charArray
    }
    setCurrentTotalDigits_1(l_currentTotalDigits) {
        this.f_currentTotalDigits := l_currentTotalDigits
    }
    getCurrentTotalDigits_0() {
        return this.f_currentTotalDigits
    }
    getMaxDigits_0() {
        return this.f_maxDigits
    }
}


