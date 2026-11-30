; Generated Code Do Not Modify
; package org.allbinary.game.health

class HealthBar extends Paintable {
    static jinterfaces := " HealthListenerInterface "
    f_animationInterface := JNull
    f_healthInterface := JNull
    f_allbinaryLayer := JNull

    initFields_HealthBar() {
    }
    jinit_HealthBar_4(l_layerInterface, l_healthInterface, l_animationInterface, l_direction) {
        this.jinit_Paintable_0()
        this.initFields_HealthBar()
        this.f_allbinaryLayer := l_layerInterface
        this.f_animationInterface := l_animationInterface
        this.f_healthInterface := l_healthInterface
        this.f_healthInterface.addListener_1(this)
        this.onHealthChange_0()
        return this
    }
    onHealthChange_0() {
        this.f_animationInterface.onHealthChange_1(JR.idiv(JR.i32(this.f_healthInterface.getHealth_0() * this.f_allbinaryLayer.getWidth_0()), this.f_healthInterface.getMaxHealth_0()))
    }
    paint_1(l_graphics) {
        this.f_animationInterface.paintXY_3(l_graphics, 0, 0)
    }
    paintThreed_1(l_graphics) {
        this.f_animationInterface.paintThreedXYZ_4(l_graphics, 0, 0, 0)
    }
}


