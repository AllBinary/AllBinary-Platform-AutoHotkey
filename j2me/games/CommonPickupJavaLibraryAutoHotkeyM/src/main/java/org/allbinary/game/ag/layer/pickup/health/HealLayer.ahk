; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.pickup.health

class HealLayer extends AllBinaryLayer {
    static jinterfaces := " HealthVisitorInterface "

    initFields_HealLayer() {
    }
    jinit_HealLayer_0() {
        this.jinit_AllBinaryLayer_3(StringUtil.getInstance_0().f_EMPTY_STRING, Rectangle().jinit_Rectangle_3(PointFactory.getInstance_0().f_ZERO_ZERO, 0, 0), ViewPosition.getInstanceD_0())
        this.initFields_HealLayer()
        return this
    }
    paint_1(l_graphics) {
    }
    visit_1(l_healthInterface) {
        if (l_healthInterface.isAlive_0()) {
            l_healthInterface.healMax_0()
        } else {
            this.f_logUtil.putF_3("Heal attempt on dead: Does not currently occur", this, "visit")
        }
    }
}


