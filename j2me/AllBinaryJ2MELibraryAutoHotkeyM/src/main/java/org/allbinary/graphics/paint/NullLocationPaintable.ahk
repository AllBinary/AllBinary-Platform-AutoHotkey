; Generated Code Do Not Modify
; package org.allbinary.graphics.paint

class NullLocationPaintable extends LocationPaintable {
    static f_instanceC := JNull

    static __New() {
        if (this.Prototype.__Class != "NullLocationPaintable")
            return
        NullLocationPaintable.f_instanceC := NullLocationPaintable().jinit_NullLocationPaintable_0()
    }

    initFields_NullLocationPaintable() {
    }

    jinit_NullLocationPaintable_0() {
        this.jinit_LocationPaintable_0()
        this.initFields_NullLocationPaintable()
        return this
    }
    static getInstance_0() {
        return NullLocationPaintable.f_instanceC
    }
}


