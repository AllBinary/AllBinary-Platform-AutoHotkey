; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class GameCanvasPaintHelper extends ProcessPaintable {
    f_gameCanvas := JNull

    initFields_GameCanvasPaintHelper() {
    }
    jinit_GameCanvasPaintHelper_1(l_gameCanvas) {
        this.jinit_ProcessPaintable_0()
        this.initFields_GameCanvasPaintHelper()
        this.f_gameCanvas := l_gameCanvas
        return this
    }
    process_0() {
    }
    paint_1(l_graphics) {
        this.f_gameCanvas.draw_1(l_graphics)
    }
}


