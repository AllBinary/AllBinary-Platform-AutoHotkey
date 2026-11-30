; Generated Code Do Not Modify
; package org.allbinary.game.paint

class OverScanColorFillPaintable extends ColorFillPaintable {

    initFields_OverScanColorFillPaintable() {
    }
    jinit_OverScanColorFillPaintable_1(l_basicColor) {
        this.jinit_ColorFillPaintable_1(l_basicColor)
        this.initFields_OverScanColorFillPaintable()
        return this
    }
    paint_1(l_graphics) {
        l_graphics.setColor_1(this.f_colorP)
        l_graphics.fillRect_4(JR.i32(-(l_graphics.getClipX_0())), JR.i32(-(l_graphics.getClipY_0())), JR.i32(this.f_displayInfoSingleton.getLastWidth_0() + (JR.i32(l_graphics.getClipX_0() * 2))), JR.i32(this.f_displayInfoSingleton.getLastHeight_0() + (JR.i32(l_graphics.getClipY_0() * 2))))
    }
}


