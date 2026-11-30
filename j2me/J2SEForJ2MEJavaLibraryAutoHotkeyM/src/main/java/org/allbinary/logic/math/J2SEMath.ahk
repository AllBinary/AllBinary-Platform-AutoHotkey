; Generated Code Do Not Modify
; package org.allbinary.logic.math

class J2SEMath extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "J2SEMath")
            return
        J2SEMath.f_instance := J2SEMath().jinit_J2SEMath_0()
    }

    initFields_J2SEMath() {
    }

    jinit_J2SEMath_0() {
        this.jinit_JObject_0()
        this.initFields_J2SEMath()
        return this
    }
    static getInstance_0() {
        return J2SEMath.f_instance
    }
    round_1(l_value) {
        return Math.round_1(l_value)
    }
    abs_1(l_value) {
        return (((l_value < 0.0)) ? (-(l_value)) : l_value)
    }
    absdouble_1(l_value) {
        return (((l_value < 0.0)) ? (-(l_value)) : l_value)
    }
}


