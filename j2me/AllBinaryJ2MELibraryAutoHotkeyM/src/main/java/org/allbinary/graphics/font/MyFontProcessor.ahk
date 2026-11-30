; Generated Code Do Not Modify
; package org.allbinary.graphics.font

class MyFontProcessor extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "MyFontProcessor")
            return
        MyFontProcessor.f_instance := MyFontProcessor().jinit_MyFontProcessor_0()
    }

    initFields_MyFontProcessor() {
    }

    jinit_MyFontProcessor_0() {
        this.jinit_JObject_0()
        this.initFields_MyFontProcessor()
        return this
    }
    static defaultCharWidth_1(l_font) {
        return l_font.charWidth_1(67)
    }
    static defaultStringWidth_2(l_font, l_size) {
        return (MyFontProcessor.defaultCharWidth_1(l_font) * l_size)
    }
    static getInstance_0() {
        return MyFontProcessor.f_instance
    }
    process_1(l_graphics) {
    }
}


