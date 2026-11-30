; Generated Code Do Not Modify
; package org.allbinary.graphics.paint

class NullInitUpdatePaintable extends InitUpdatePaintable {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "NullInitUpdatePaintable")
            return
        NullInitUpdatePaintable.f_SINGLETON := NullInitUpdatePaintable().jinit_NullInitUpdatePaintable_0()
    }

    initFields_NullInitUpdatePaintable() {
    }
    jinit_NullInitUpdatePaintable_0() {
        this.jinit_InitUpdatePaintable_0()
        this.initFields_NullInitUpdatePaintable()
        return this
    }
    static getInstance_0() {
        return NullInitUpdatePaintable.f_SINGLETON
    }
}


