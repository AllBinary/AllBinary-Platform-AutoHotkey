; Generated Code Do Not Modify
; package org.allbinary.graphics.displayable.screen

class FullScreenPaintableFactory extends JObject {
    f_paintable := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "FullScreenPaintableFactory")
            return
        FullScreenPaintableFactory.f_instance := FullScreenPaintableFactory().jinit_FullScreenPaintableFactory_0()
    }

    initFields_FullScreenPaintableFactory() {
        this.f_paintable := FullScreenPaintable.getInstance_0()
    }

    jinit_FullScreenPaintableFactory_0() {
        this.jinit_JObject_0()
        this.initFields_FullScreenPaintableFactory()
        return this
    }
    static getInstance_0() {
        return FullScreenPaintableFactory.f_instance
    }
}


