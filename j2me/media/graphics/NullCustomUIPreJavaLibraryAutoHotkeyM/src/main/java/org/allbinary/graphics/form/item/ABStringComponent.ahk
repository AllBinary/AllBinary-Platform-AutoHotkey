; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item

class ABStringComponent extends JObject {
    static f_NULL_STRING_COMPONENT := JNull

    static __New() {
        if (this.Prototype.__Class != "ABStringComponent")
            return
        ABStringComponent.f_NULL_STRING_COMPONENT := ABStringComponent().jinit_ABStringComponent_2(BasicColorFactory.getInstance_0().f_BLACK, BasicColorFactory.getInstance_0().f_WHITE)
    }

    initFields_ABStringComponent() {
    }
    getBackgroundBasicColor_0() {
        return BasicColorFactory.getInstance_0().f_WHITE
    }
    jinit_ABStringComponent_2(l_backgroundBasicColor, l_foregroundBasicColor) {
        this.jinit_JObject_0()
        this.initFields_ABStringComponent()
        return this
    }
    getForegroundBasicColor_0() {
        return BasicColorFactory.getInstance_0().f_WHITE
    }
    setForegroundBasicColor_1(l_foregroundBasicColor) {
    }
}


