; Generated Code Do Not Modify
; package org.allbinary.game.paint

class ColorFillPaintable extends ColorFillBasePaintable {
    f_displayInfoSingleton := JNull

    initFields_ColorFillPaintable() {
        this.f_displayInfoSingleton := DisplayInfoSingleton.getInstance_0()
    }
    jinit_ColorFillPaintable_1(l_basicColor) {
        this.jinit_ColorFillBasePaintable_1(l_basicColor)
        this.initFields_ColorFillPaintable()
        return this
    }
    paint_1(l_graphics) {
        l_graphics.setColor_1(this.f_colorP)
        l_graphics.fillRect_4(0, 0, this.f_displayInfoSingleton.getLastWidth_0(), this.f_displayInfoSingleton.getLastHeight_0())
    }
}


