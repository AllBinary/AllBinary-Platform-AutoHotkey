; Generated Code Do Not Modify
; package org.allbinary.graphics.color

class ColorChangeEvent extends AllBinaryEventObject {
    f_basicColor := JNull

    initFields_ColorChangeEvent() {
        this.f_basicColor := BasicColorFactory.getInstance_0().f_WHITE
    }
    jinit_ColorChangeEvent_1(l_anyType) {
        this.jinit_AllBinaryEventObject_1(l_anyType)
        this.initFields_ColorChangeEvent()
        return this
    }
    setBasicColorP_1(l_basicColor) {
        this.f_basicColor := l_basicColor
    }
    getBasicColorP_0() {
        return this.f_basicColor
    }
}


