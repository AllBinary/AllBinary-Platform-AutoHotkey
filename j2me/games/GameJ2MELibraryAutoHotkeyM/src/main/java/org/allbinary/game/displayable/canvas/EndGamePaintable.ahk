; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class EndGamePaintable extends Paintable {
    f_gameCanvas := JNull

    initFields_EndGamePaintable() {
    }
    jinit_EndGamePaintable_1(l_gameCanvas) {
        this.jinit_Paintable_0()
        this.initFields_EndGamePaintable()
        this.f_gameCanvas := l_gameCanvas
        return this
    }
    paint_1(l_graphics) {
        this.f_gameCanvas.paintGameOver_1(l_graphics)
    }
}


