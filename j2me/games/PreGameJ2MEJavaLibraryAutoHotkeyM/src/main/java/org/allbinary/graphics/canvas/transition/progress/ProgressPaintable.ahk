; Generated Code Do Not Modify
; package org.allbinary.graphics.canvas.transition.progress

class ProgressPaintable extends Paintable {
    f_progressCanvas := JNull

    initFields_ProgressPaintable() {
    }
    jinit_ProgressPaintable_1(l_progressCanvas) {
        this.jinit_Paintable_0()
        this.initFields_ProgressPaintable()
        this.f_progressCanvas := l_progressCanvas
        return this
    }
    paint_1(l_graphics) {
        this.f_progressCanvas.paint2_1(l_graphics)
    }
}


