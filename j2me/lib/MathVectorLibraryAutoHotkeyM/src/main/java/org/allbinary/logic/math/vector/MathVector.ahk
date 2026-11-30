; Generated Code Do Not Modify
; package org.allbinary.logic.math.vector

class MathVector extends JObject {
    static jinterfaces := " MathVectorInterface "
    f_magnitudeBasicDecimal := JNull
    f_direction := 0
    f_resultBasicDecimal := JNull

    initFields_MathVector() {
    }
    jinit_MathVector_2(l_magnitudeBasicDecimal, l_direction) {
        this.jinit_JObject_0()
        this.initFields_MathVector()
        this.f_magnitudeBasicDecimal := l_magnitudeBasicDecimal
        this.f_direction := l_direction
        return this
    }
    getMagnitude_0() {
        return this.f_magnitudeBasicDecimal
    }
    getDirection_0() {
        return this.f_direction
    }
    getResult_0() {
        return this.f_resultBasicDecimal
    }
}


