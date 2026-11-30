; Generated Code Do Not Modify
; package org.allbinary.game.layer

class SWTBlackPaintable extends Paintable {
    f_basicSetColorUtil := JNull
    f_BLACK := JNull

    initFields_SWTBlackPaintable() {
        this.f_basicSetColorUtil := BasicColorSetUtil.getInstance_0()
        this.f_BLACK := BasicColorFactory.getInstance_0().f_BLACK
    }

    jinit_SWTBlackPaintable_0() {
        this.jinit_Paintable_0()
        this.initFields_SWTBlackPaintable()
        return this
    }
    paint_1(l_graphics) {
        this.f_basicSetColorUtil.setBasicColorP_2(l_graphics, this.f_BLACK)
    }
}


