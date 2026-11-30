; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.pickup.life

class LifeLayer extends AllBinaryLayer {
    static jinterfaces := " LifeVisitorInterface "

    initFields_LifeLayer() {
    }
    jinit_LifeLayer_0() {
        this.jinit_AllBinaryLayer_3(StringUtil.getInstance_0().f_EMPTY_STRING, Rectangle().jinit_Rectangle_3(PointFactory.getInstance_0().f_ZERO_ZERO, 0, 0), ViewPosition.getInstanceD_0())
        this.initFields_LifeLayer()
        return this
    }
    paint_1(l_graphics) {
    }
    visit_1(l_lifeInterface) {
        l_lifeInterface.add_1(JR.i16(1))
    }
}


