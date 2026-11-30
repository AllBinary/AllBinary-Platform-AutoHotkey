; Generated Code Do Not Modify
; package org.allbinary.game.paint

class ColorFillBasePaintable extends Paintable {
    static jinterfaces := " ColorCompositeInterface "
    f_basicColor := JNull
    f_colorP := 0

    initFields_ColorFillBasePaintable() {
        this.f_basicColor := BasicColorFactory.getInstance_0().f_WHITE
    }
    jinit_ColorFillBasePaintable_1(l_basicColor) {
        this.jinit_Paintable_0()
        this.initFields_ColorFillBasePaintable()
        this.setBasicColorP_1(l_basicColor)
        return this
    }
    setBasicColorP_1(l_basicColor) {
        this.f_basicColor := l_basicColor
        this.setColor_1(this.getBasicColorP_0().intValue_0())
    }
    getBasicColorP_0() {
        return this.f_basicColor
    }
    getColor_0() {
        return this.f_colorP
    }
    setColor_1(l_color) {
        this.f_colorP := l_color
    }
    paint_1(l_graphics) {
    }
}


