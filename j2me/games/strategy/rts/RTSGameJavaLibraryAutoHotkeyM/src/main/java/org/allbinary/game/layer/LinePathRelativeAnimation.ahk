; Generated Code Do Not Modify
; package org.allbinary.game.layer

class LinePathRelativeAnimation extends LinePathAnimation {
    static f_instanceC := JNull

    static __New() {
        if (this.Prototype.__Class != "LinePathRelativeAnimation")
            return
        LinePathRelativeAnimation.f_instanceC := LinePathRelativeAnimation().jinit_LinePathRelativeAnimation_0()
    }

    initFields_LinePathRelativeAnimation() {
    }

    jinit_LinePathRelativeAnimation_0() {
        this.jinit_LinePathAnimation_0()
        this.initFields_LinePathRelativeAnimation()
        return this
    }
    static getInstance_0() {
        return LinePathRelativeAnimation.f_instanceC
    }
    paint_4(l_graphics, l_point, l_nextPoint, l_tiledLayer) {
        l_graphics.drawLine_4(JR.i32(l_nextPoint.getX_0() - l_tiledLayer.getXP_0()), JR.i32(l_nextPoint.getY_0() - l_tiledLayer.getYP_0()), JR.i32(l_point.getX_0() - l_tiledLayer.getXP_0()), JR.i32(l_point.getY_0() - l_tiledLayer.getYP_0()))
    }
}


