; Generated Code Do Not Modify
; package org.allbinary.logic.math

class SmallIntegerSingletonFactory extends JObject {
    f_NEGATIVE_MAX := 0
    f_POSITIVE_MAX := 0
    f_INTEGER_ARRAY := JNull
    f_STRING_ARRAY := JNull
    f_MIN := 0
    f_lastMin := 0
    f_lastNegativeMin := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "SmallIntegerSingletonFactory")
            return
        SmallIntegerSingletonFactory.f_instance := SmallIntegerSingletonFactory().jinit_SmallIntegerSingletonFactory_0()
    }

    initFields_SmallIntegerSingletonFactory() {
        this.f_NEGATIVE_MAX := 500
        this.f_POSITIVE_MAX := 0x2D1
        this.f_INTEGER_ARRAY := JR.newArray(JR.i32(this.f_NEGATIVE_MAX + this.f_POSITIVE_MAX), JNull)
        this.f_STRING_ARRAY := JR.newArray(JR.i32(this.f_NEGATIVE_MAX + this.f_POSITIVE_MAX), JNull)
        this.f_MIN := 0
        this.f_lastMin := 0
        this.f_lastNegativeMin := 0
    }
    static getInstance_0() {
        return SmallIntegerSingletonFactory.f_instance
    }
    getMin_0() {
        l_minAllowed := this.getMinAllowed_0()
        if ((this.f_MIN <= l_minAllowed)) {
            if (J2MEUtil.isJ2ME_0()) {
            } else if (AndroidUtil.isAndroid_0()) {
                l_logUtil := LogUtil.getInstance_0()
                l_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Android InputFactory was initialized before GameMidlet: ").appendint_1(this.f_MIN).toString_0(), this, "getMin")
                this.initWithRange_2(0x291, 6)
            } else {
                l_logUtil := LogUtil.getInstance_0()
                l_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("InputFactory was initialized before GameMidlet or KeyFactoryInitializer - Currently this is occurs on JS build by TouchMotionGestureFactory constructor: ").appendint_1(this.f_MIN).toString_0(), this, "getMin")
                this.initWithRange_2(0x2D0, 6)
            }
        }
        if ((this.f_MIN <= l_minAllowed)) {
            l_logUtil := LogUtil.getInstance_0()
            l_logUtil.put_4("This means you loaded the InputFactory before determining the platform input size requirements.", this, "getMin", Exception().jinit_Exception_0())
        }
        return this.f_MIN
    }
    getMinAllowed_0() {
        if (J2MEUtil.isJ2ME_0()) {
            return 0
        } else {
            if (AndroidUtil.isAndroid_0()) {
                return 0x101
            } else {
                return 23
            }
        }
    }
    initWithRange_2(l_value, l_negativeValue) {
        l_index := JR.i32(l_value - 1)
        jforN68473 := true
        while ((jforN68473 ? (jforN68473 := false, true) : (l_index--, true)) && ((l_index >= this.f_lastMin))) {
            this.f_INTEGER_ARRAY[JR.i32(l_index + this.f_NEGATIVE_MAX) + 1] := l_index
        }
        l_index := JR.i32(l_negativeValue - 1)
        jforN68634 := true
        while ((jforN68634 ? (jforN68634 := false, true) : (l_index--, true)) && ((l_index >= this.f_lastNegativeMin))) {
            this.f_INTEGER_ARRAY[l_index + 1] := JR.i32(-(l_index))
        }
        if ((this.f_lastMin < l_value)) {
            this.f_lastMin := l_value
            this.f_MIN := l_value
        }
        if ((this.f_lastNegativeMin < l_negativeValue)) {
            this.f_lastNegativeMin := l_negativeValue
        }
    }
    init_0() {
        if (((this.f_lastMin < this.f_POSITIVE_MAX) || (this.f_lastNegativeMin < this.f_NEGATIVE_MAX))) {
            l_index := JR.i32(this.f_POSITIVE_MAX - 1)
            jforN69060 := true
            while ((jforN69060 ? (jforN69060 := false, true) : (l_index--, true)) && ((l_index >= this.f_lastMin))) {
                this.f_INTEGER_ARRAY[JR.i32(l_index + this.f_NEGATIVE_MAX) + 1] := l_index
            }
            l_index := JR.i32(this.f_NEGATIVE_MAX - 1)
            jforN69224 := true
            while ((jforN69224 ? (jforN69224 := false, true) : (l_index--, true)) && ((l_index >= this.f_lastNegativeMin))) {
                this.f_INTEGER_ARRAY[l_index + 1] := JR.i32(-(l_index))
            }
            this.f_lastMin := this.f_POSITIVE_MAX
            this.f_MIN := this.f_lastMin
            this.f_lastNegativeMin := this.f_NEGATIVE_MAX
        }
    }
    jinit_SmallIntegerSingletonFactory_0() {
        this.jinit_JObject_0()
        this.initFields_SmallIntegerSingletonFactory()
        this.initWithRange_2(23, 0)
        return this
    }
    getAt_1(l_index) {
        return this.f_INTEGER_ARRAY[JR.i32(l_index + this.f_NEGATIVE_MAX) + 1]
    }
    getAtNoThrow_1(l_index) {
        if ((JR.i32(l_index + this.f_NEGATIVE_MAX) > JR.i32(this.f_INTEGER_ARRAY.Length - 1))) {
            return this.f_INTEGER_ARRAY[JR.i32(JR.i32(-(1)) + this.f_NEGATIVE_MAX) + 1]
        }
        return this.f_INTEGER_ARRAY[JR.i32(l_index + this.f_NEGATIVE_MAX) + 1]
    }
    createInstance_1(l_index) {
        l_integer := this.getAt_1(l_index)
        if ((l_integer == JNull)) {
            l_integer := l_index
        }
        return l_integer
    }
    getString_1(l_index) {
        l_i := JR.i32(l_index + this.f_NEGATIVE_MAX)
        if ((this.f_STRING_ARRAY[l_i + 1] == JNull)) {
            this.f_STRING_ARRAY[l_i + 1] := this.f_INTEGER_ARRAY[l_i + 1].toString_0()
        }
        return this.f_STRING_ARRAY[l_i + 1]
    }
}


