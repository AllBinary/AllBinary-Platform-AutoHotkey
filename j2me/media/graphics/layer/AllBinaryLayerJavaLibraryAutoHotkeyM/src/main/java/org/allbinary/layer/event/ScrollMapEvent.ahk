; Generated Code Do Not Modify
; package org.allbinary.layer.event

class ScrollMapEvent extends AllBinaryEventObject {
    f_dx := 0
    f_dy := 0

    initFields_ScrollMapEvent() {
    }
    jinit_ScrollMapEvent_1(l_anyType) {
        this.jinit_AllBinaryEventObject_1(l_anyType)
        this.initFields_ScrollMapEvent()
        return this
    }
    setDx_1(l_dx) {
        this.f_dx := l_dx
    }
    getDx_0() {
        return this.f_dx
    }
    setDy_1(l_dy) {
        this.f_dy := l_dy
    }
    getDy_0() {
        return this.f_dy
    }
    setDxDy_2(l_dx, l_dy) {
        this.f_dx := l_dx
        this.f_dy := l_dy
    }
}


