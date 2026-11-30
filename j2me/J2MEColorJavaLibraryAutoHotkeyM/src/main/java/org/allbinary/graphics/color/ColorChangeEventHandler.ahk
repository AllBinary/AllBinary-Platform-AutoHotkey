; Generated Code Do Not Modify
; package org.allbinary.graphics.color

class ColorChangeEventHandler extends BasicEventHandler {
    static f_eventHandler := JNull

    static __New() {
        if (this.Prototype.__Class != "ColorChangeEventHandler")
            return
        ColorChangeEventHandler.f_eventHandler := ColorChangeEventHandler().jinit_ColorChangeEventHandler_0()
    }

    initFields_ColorChangeEventHandler() {
    }
    jinit_ColorChangeEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_ColorChangeEventHandler()
        return this
    }
    static getInstance_0() {
        return ColorChangeEventHandler.f_eventHandler
    }
}


