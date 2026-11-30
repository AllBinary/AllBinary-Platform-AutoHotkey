; Generated Code Do Not Modify
; package org.allbinary.logic.math.vector

class YAxisMathVector extends MathVector {

    initFields_YAxisMathVector() {
    }
    jinit_YAxisMathVector_2(l_magnitudeBasicDecimal, l_direction) {
        this.jinit_MathVector_2(l_magnitudeBasicDecimal, l_direction)
        this.initFields_YAxisMathVector()
        this.calculate_0()
        return this
    }
    getResult_0() {
        return this.f_resultBasicDecimal
    }
    calculate_0() {
        l_result := YAxisMathVectorUtil.calculate_2(this.getMagnitude_0().getUnscaled_0(), this.getDirection_0())
        this.f_resultBasicDecimal := BasicDecimal().jinit_BasicDecimal_1(l_result)
    }
}


