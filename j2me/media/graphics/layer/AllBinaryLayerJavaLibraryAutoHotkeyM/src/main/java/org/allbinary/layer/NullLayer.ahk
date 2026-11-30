; Generated Code Do Not Modify
; package org.allbinary.layer

class NullLayer extends Layer {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "NullLayer")
            return
        NullLayer.f_instance := NullLayer().jinit_NullLayer_0()
    }

    initFields_NullLayer() {
    }
    static getInstance_0() {
        return NullLayer.f_instance
    }
    jinit_NullLayer_0() {
        this.jinit_Layer_2(0, 0)
        this.initFields_NullLayer()
        return this
    }
    paint_1(l_graphics) {
    }
}


