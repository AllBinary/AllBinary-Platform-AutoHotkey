; Generated Code Do Not Modify
; package org.allbinary.game.layer

class LinePathAnimation extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LinePathAnimation")
            return
        LinePathAnimation.f_instance := LinePathAnimation().jinit_LinePathAnimation_0()
    }

    initFields_LinePathAnimation() {
    }

    jinit_LinePathAnimation_0() {
        this.jinit_JObject_0()
        this.initFields_LinePathAnimation()
        return this
    }
    static getInstance_0() {
        return LinePathAnimation.f_instance
    }
    paint_4(l_graphics, l_point, l_nextPoint, l_tiledLayer) {
        l_graphics.drawLine_4(l_nextPoint.getX_0(), l_nextPoint.getY_0(), l_point.getX_0(), l_point.getY_0())
    }
}


