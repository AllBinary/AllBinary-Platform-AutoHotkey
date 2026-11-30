; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.hud.basic.life

class LivesHudWidget extends BasicHud {
    static jinterfaces := " PaintableInterface "
    f_lifeInterface := JNull
    f_xArray := JNull
    f_animationInterface := JNull

    initFields_LivesHudWidget() {
    }
    jinit_LivesHudWidget_4(l_animationInterface, l_lifeInterface, l_location, l_direction) {
        this.jinit_BasicHud_4(l_location, l_direction, 2, BasicColorFactory.getInstance_0().f_WHITE)
        this.initFields_LivesHudWidget()
        this.f_lifeInterface := l_lifeInterface
        l_size := this.getLifeInterface_0().getMaxlives_0()
        this.f_xArray := JR.newArray(l_size, 0)
        this.f_animationInterface := l_animationInterface
        this.f_updateMaxWidth := JR.i32(this.f_lifeInterface.getMaxlives_0() * 16)
        this.f_updateMaxHeight := 16
        return this
    }
    updateMeasurement_1(l_graphics) {
        super.updateMeasurement_1(l_graphics)
        l_maxLives := this.getLifeInterface_0().getMaxlives_0()
        l_index := 0
        jforN69814 := true
        while ((jforN69814 ? (jforN69814 := false, true) : (l_index++, true)) && ((l_index < l_maxLives))) {
            this.f_xArray[l_index + 1] := JR.i32(this.getX_0() + (JR.i32(l_index * 16)))
        }
    }
    onDisplayChangeEvent_1(l_displayChangeEvent) {
        super.onDisplayChangeEvent_1(l_displayChangeEvent)
        this.f_myFontProcessor := this.f_updateMyFontProcessor
    }
    setX_1(l_x) {
        super.setX_1(l_x)
        this.f_myFontProcessor := this.f_updateMyFontProcessor
    }
    paint_1(l_graphics) {
        this.f_myFontProcessor.process_1(l_graphics)
        l_index := this.getLifeInterface_0().get_0()
        while ((((--l_index) >= 0))) {
            this.f_animationInterface.paintXY_3(l_graphics, this.f_xArray[l_index + 1], this.getY_0())
        }
    }
    paintThreed_1(l_graphics) {
    }
    getLifeInterface_0() {
        return this.f_lifeInterface
    }
}


