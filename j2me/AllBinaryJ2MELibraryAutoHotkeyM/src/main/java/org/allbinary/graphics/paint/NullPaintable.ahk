; Generated Code Do Not Modify
; package org.allbinary.graphics.paint

class NullPaintable extends Paintable {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "NullPaintable")
            return
        NullPaintable.f_SINGLETON := NullPaintable().jinit_NullPaintable_0()
    }

    initFields_NullPaintable() {
    }
    jinit_NullPaintable_0() {
        this.jinit_Paintable_0()
        this.initFields_NullPaintable()
        return this
    }
    static getInstance_0() {
        return NullPaintable.f_SINGLETON
    }
}


