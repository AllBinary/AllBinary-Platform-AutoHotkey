; Generated Code Do Not Modify
; package org.allbinary.graphics

class Line extends JObject {
    f_p1 := JNull
    f_p2 := JNull
    f_deltaX := 0.0
    f_deltaY := 0.0

    initFields_Line() {
    }
    jinit_Line_2(l_p1, l_p2) {
        this.jinit_JObject_0()
        this.initFields_Line()
        this.f_p1 := PointFactory.getInstance_0().f_ZERO_ZERO
        this.f_p2 := this.f_p1
        this.setP1_1(l_p1)
        this.setP2_1(l_p2)
        return this
    }
    getGradient_0() {
        return JR.fdiv(this.getDeltaY_0(), this.getDeltaX_0())
    }
    update_0() {
        this.f_deltaX := (Float(this.getP1_0().getX_0()) - Float(this.getP2_0().getX_0()))
        this.f_deltaY := (Float(this.getP1_0().getY_0()) - Float(this.getP2_0().getY_0()))
    }
    getDeltaX_0() {
        return this.f_deltaX
    }
    getDeltaY_0() {
        return this.f_deltaY
    }
    getP1_0() {
        return this.f_p1
    }
    getP2_0() {
        return this.f_p2
    }
    setP1_1(l_p1) {
        this.f_p1 := l_p1
        this.update_0()
    }
    setP2_1(l_p2) {
        this.f_p2 := l_p2
        this.update_0()
    }
}


