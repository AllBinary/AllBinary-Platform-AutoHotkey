; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class NullDisplayable extends Canvas {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "NullDisplayable")
            return
        NullDisplayable.f_SINGLETON := NullDisplayable().jinit_NullDisplayable_0()
    }

    initFields_NullDisplayable() {
    }
    static getInstance_0() {
        return NullDisplayable.f_SINGLETON
    }
    jinit_NullDisplayable_0() {
        this.jinit_Canvas_0()
        this.initFields_NullDisplayable()
        return this
    }
    paint_1(l_graphics) {
    }
}


