; Generated Code Do Not Modify
; package org.allbinary.graphics.displayable.screen

class AboutPaintableFactory extends JObject {
    f_paintableArray := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AboutPaintableFactory")
            return
        AboutPaintableFactory.f_instance := AboutPaintableFactory().jinit_AboutPaintableFactory_0()
    }

    initFields_AboutPaintableFactory() {
        this.f_paintableArray := [NullPaintable.getInstance_0()]
    }

    jinit_AboutPaintableFactory_0() {
        this.jinit_JObject_0()
        this.initFields_AboutPaintableFactory()
        return this
    }
    static getInstance_0() {
        return AboutPaintableFactory.f_instance
    }
}


