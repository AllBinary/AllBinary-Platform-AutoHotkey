; Generated Code Do Not Modify
; package org.allbinary.logic.math

class BasicDecimal extends JObject {
    f_units := 0
    f_scaled := 0
    f_factor := 0
    f_factorValue := 0
    static f_ZERO_BIGDECIMAL := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicDecimal")
            return
        BasicDecimal.f_ZERO_BIGDECIMAL := BasicDecimal().jinit_BasicDecimal_1(0)
    }

    initFields_BasicDecimal() {
        this.f_factor := ScaleFactorFactory.getInstance_0().f_DEFAULT_SCALE_FACTOR
        this.f_factorValue := ScaleFactorFactory.getInstance_0().f_DEFAULT_SCALE_VALUE
    }
    static createBigDecimal_1(l_bigDecimal) {
        return BasicDecimal().jinit_BasicDecimal_1(l_bigDecimal.getUnscaled_0())
    }
    jinit_BasicDecimal_1(l_units) {
        this.jinit_JObject_0()
        this.initFields_BasicDecimal()
        this.f_units := l_units
        this.updateScaled_0()
        return this
    }
    setint_1(l_value) {
        this.f_units := l_value
        this.updateScaled_0()
    }
    setlong_1(l_value) {
        this.f_units := l_value
        this.updateScaled_0()
    }
    set_1(l_bigDecimal) {
        this.f_units := l_bigDecimal.getUnscaled_0()
        this.updateScaled_0()
    }
    addint_1(l_value) {
        this.f_units := (this.f_units + l_value)
        this.updateScaled_0()
    }
    addlong_1(l_value) {
        this.f_units := (this.f_units + l_value)
        this.updateScaled_0()
    }
    add_1(l_bigDecimal) {
        this.f_units := (this.f_units + l_bigDecimal.getUnscaled_0())
        this.updateScaled_0()
    }
    subtractint_1(l_value) {
        this.f_units := (this.f_units - l_value)
        this.updateScaled_0()
    }
    subtractlong_1(l_value) {
        this.f_units := (this.f_units - l_value)
        this.updateScaled_0()
    }
    subtract_1(l_bigDecimal) {
        this.f_units := (this.f_units - l_bigDecimal.getUnscaled_0())
        this.updateScaled_0()
    }
    multiplyint_1(l_value) {
        this.f_units := (this.f_units * l_value)
        this.updateScaled_0()
    }
    multiplylong_1(l_value) {
        this.f_units := (this.f_units * l_value)
        this.updateScaled_0()
    }
    multiply_1(l_bigDecimal) {
        this.f_units := (this.f_units * l_bigDecimal.getUnscaled_0())
        this.updateScaled_0()
    }
    divideint_1(l_value) {
        this.f_units := JR.ldiv(this.f_units, l_value)
        this.updateScaled_0()
    }
    dividelong_1(l_value) {
        this.f_units := JR.ldiv(this.f_units, l_value)
        this.updateScaled_0()
    }
    divide_1(l_bigDecimal) {
        this.f_units := JR.ldiv(this.f_units, l_bigDecimal.getUnscaled_0())
        this.updateScaled_0()
    }
    getUnscaled_0() {
        return this.f_units
    }
    updateScaled_0() {
        this.f_scaled := JR.i32((JR.ldiv(this.f_units, this.f_factorValue)))
    }
    getScaled_0() {
        return this.f_scaled
    }
    toString_0() {
        return Long.toString_1(this.f_units)
    }
    getScaledFactor_0() {
        return this.f_factor
    }
    getScaledFactorValue_0() {
        return this.f_factorValue
    }
}


