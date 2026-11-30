; Generated Code Do Not Modify
; package org.allbinary.logic.math

class SmallLongFactory extends JObject {
    f_NEGATIVE_MAX := 0
    f_POSITIVE_MAX := 0
    f_INTEGER_ARRAY := JNull
    f_STRING_ARRAY := JNull
    f_MIN := 0
    f_lastMin := 0
    f_lastNegativeMin := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "SmallLongFactory")
            return
        SmallLongFactory.f_instance := SmallLongFactory().jinit_SmallLongFactory_0()
    }

    initFields_SmallLongFactory() {
        this.f_NEGATIVE_MAX := 500
        this.f_POSITIVE_MAX := 0x2D1
        this.f_INTEGER_ARRAY := JR.newArray(JR.i32(this.f_NEGATIVE_MAX + this.f_POSITIVE_MAX), JNull)
        this.f_STRING_ARRAY := JR.newArray(JR.i32(this.f_NEGATIVE_MAX + this.f_POSITIVE_MAX), JNull)
        this.f_MIN := 0
        this.f_lastMin := 0
        this.f_lastNegativeMin := 0
    }
    static getInstance_0() {
        return SmallLongFactory.f_instance
    }
    initWithRange_2(l_value, l_negativeValue) {
        l_index := JR.i32(l_value - 1)
        jforN66459 := true
        while ((jforN66459 ? (jforN66459 := false, true) : (l_index--, true)) && ((l_index >= this.f_lastMin))) {
            this.f_INTEGER_ARRAY[JR.i32(l_index + this.f_NEGATIVE_MAX) + 1] := l_index
        }
        l_index := JR.i32(l_negativeValue - 1)
        jforN66620 := true
        while ((jforN66620 ? (jforN66620 := false, true) : (l_index--, true)) && ((l_index >= this.f_lastNegativeMin))) {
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
        if ((this.f_INTEGER_ARRAY[1] == JNull)) {
            if (((this.f_lastMin < this.f_POSITIVE_MAX) || (this.f_lastNegativeMin < this.f_NEGATIVE_MAX))) {
                l_index := JR.i32(this.f_POSITIVE_MAX - 1)
                jforN67081 := true
                while ((jforN67081 ? (jforN67081 := false, true) : (l_index--, true)) && ((l_index >= this.f_lastMin))) {
                    this.f_INTEGER_ARRAY[JR.i32(l_index + this.f_NEGATIVE_MAX) + 1] := l_index
                }
                l_index := JR.i32(this.f_NEGATIVE_MAX - 1)
                jforN67245 := true
                while ((jforN67245 ? (jforN67245 := false, true) : (l_index--, true)) && ((l_index >= this.f_lastNegativeMin))) {
                    this.f_INTEGER_ARRAY[l_index + 1] := JR.i32(-(l_index))
                }
                this.f_lastMin := this.f_POSITIVE_MAX
                this.f_lastNegativeMin := this.f_NEGATIVE_MAX
            }
        }
    }
    jinit_SmallLongFactory_0() {
        this.jinit_JObject_0()
        this.initFields_SmallLongFactory()
        return this
    }
    getInstanceNoThrow_1(l_index) {
        if (((l_index + this.f_NEGATIVE_MAX) > JR.i32(this.f_INTEGER_ARRAY.Length - 1))) {
            return this.f_INTEGER_ARRAY[JR.i32(JR.i32(-(1)) + this.f_NEGATIVE_MAX) + 1]
        }
        return this.f_INTEGER_ARRAY[JR.i32((JR.i32(l_index)) + this.f_NEGATIVE_MAX) + 1]
    }
    getString_1(l_index) {
        l_i := JR.i32(l_index + this.f_NEGATIVE_MAX)
        if ((this.f_STRING_ARRAY[l_i + 1] == JNull)) {
            this.f_STRING_ARRAY[l_i + 1] := this.f_INTEGER_ARRAY[l_i + 1].toString_0()
        }
        return this.f_STRING_ARRAY[l_i + 1]
    }
}


