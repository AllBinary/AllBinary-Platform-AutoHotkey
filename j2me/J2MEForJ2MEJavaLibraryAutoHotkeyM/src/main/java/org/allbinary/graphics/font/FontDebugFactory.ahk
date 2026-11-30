; Generated Code Do Not Modify
; package org.allbinary.graphics.font

class FontDebugFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "FontDebugFactory")
            return
        FontDebugFactory.f_instance := FontDebugFactory().jinit_FontDebugFactory_0()
    }

    initFields_FontDebugFactory() {
    }

    jinit_FontDebugFactory_0() {
        this.jinit_JObject_0()
        this.initFields_FontDebugFactory()
        return this
    }
    static getInstance_0() {
        return FontDebugFactory.f_instance
    }
    setFont_2(l_font, l_graphics) {
        l_graphics.setFont_1(l_font)
    }
}


