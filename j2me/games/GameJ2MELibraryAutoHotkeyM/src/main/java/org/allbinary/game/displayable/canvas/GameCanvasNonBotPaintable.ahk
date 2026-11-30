; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class GameCanvasNonBotPaintable extends Paintable {
    f_gameCanvas := JNull

    initFields_GameCanvasNonBotPaintable() {
    }
    jinit_GameCanvasNonBotPaintable_1(l_gameCanvas) {
        this.jinit_Paintable_0()
        this.initFields_GameCanvasNonBotPaintable()
        this.f_gameCanvas := l_gameCanvas
        return this
    }
    paint_1(l_graphics) {
        this.f_gameCanvas.nonBotPaint_1(l_graphics)
    }
}


