; Generated Code Do Not Modify
; package org.allbinary.logic.math.vector

class XAxisMathVector extends MathVector {

    initFields_XAxisMathVector() {
    }
    jinit_XAxisMathVector_2(l_magnitudeBasicDecimal, l_direction) {
        this.jinit_MathVector_2(l_magnitudeBasicDecimal, l_direction)
        this.initFields_XAxisMathVector()
        this.calculate_0()
        return this
    }
    calculate_0() {
        l_result := YAxisMathVectorUtil.calculate_2(this.getMagnitude_0().getUnscaled_0(), this.getDirection_0())
        this.f_resultBasicDecimal := BasicDecimal().jinit_BasicDecimal_1(l_result)
    }
}


