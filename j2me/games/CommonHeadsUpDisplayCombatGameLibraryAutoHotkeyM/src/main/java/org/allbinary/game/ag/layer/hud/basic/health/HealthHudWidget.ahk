; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.hud.basic.health

class HealthHudWidget extends BasicHud {
    static jinterfaces := " PaintableInterface HealthListenerInterface "
    f_healthScale := 0
    f_animationInterface := JNull
    f_healthInterface := JNull
    f_max := 0
    f_xArray := JNull
    f_gameTickTimeDelayHelper := JNull
    f_timeDelayHelper := JNull
    f_slowBeatTimeDelayHelper := JNull
    f_mediumBeatTimeDelayHelper := JNull
    f_fastBeatTimeDelayHelper := JNull

    initFields_HealthHudWidget() {
        this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory.getInstance_0()
        this.f_timeDelayHelper := NoTimeDelayHelper.f_SINGLETON
        this.f_slowBeatTimeDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(1280)
        this.f_mediumBeatTimeDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(640)
        this.f_fastBeatTimeDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(320)
    }
    jinit_HealthHudWidget_4(l_animationInterface, l_healthInterface, l_location, l_direction) {
        this.jinit_BasicHud_4(l_location, l_direction, 2, BasicColorFactory.getInstance_0().f_WHITE)
        this.initFields_HealthHudWidget()
        this.f_animationInterface := l_animationInterface
        this.f_healthInterface := l_healthInterface
        this.f_healthInterface.addListener_1(this)
        this.f_healthScale := JR.i32((JR.idiv(this.f_healthInterface.getMaxHealth_0(), 6)) + 1)
        this.onHealthChange_0()
        this.f_updateMaxWidth := JR.i32(l_healthInterface.getMaxHealth_0() * 16)
        this.f_updateMaxHeight := 16
        this.f_xArray := JR.newArray(30, 0)
        this.update_0()
        return this
    }
    update_0() {
        if ((this.f_xArray != JNull)) {
            l_index := 0
            jforN70188 := true
            while ((jforN70188 ? (jforN70188 := false, true) : (l_index++, true)) && ((l_index < this.f_xArray.Length))) {
                this.f_xArray[l_index + 1] := JR.i32(this.getX_0() + (JR.i32(l_index * 16)))
            }
        }
    }
    setX_1(l_x) {
        super.setX_1(l_x)
        this.update_0()
    }
    onHealthChange_0() {
        this.f_max := (JR.idiv(this.f_healthInterface.getHealth_0(), this.f_healthScale))
        this.f_timeDelayHelper := NoTimeDelayHelper.f_SINGLETON
        if (((this.f_max <= 1) && this.f_healthInterface.isAlive_0())) {
            this.f_max := 1
            if ((JR.i32(this.f_healthScale - this.f_healthInterface.getHealth_0()) > JR.idiv((JR.i32(this.f_healthScale * 2)), 3))) {
                this.f_timeDelayHelper := this.f_slowBeatTimeDelayHelper
            } else if ((JR.i32(this.f_healthScale - this.f_healthInterface.getHealth_0()) > JR.idiv(this.f_healthScale, 3))) {
                this.f_timeDelayHelper := this.f_mediumBeatTimeDelayHelper
            } else {
                this.f_timeDelayHelper := this.f_fastBeatTimeDelayHelper
            }
        }
    }
    paint_1(l_graphics) {
        this.f_myFontProcessor.process_1(l_graphics)
        l_index := 0
        jforN71182 := true
        while ((jforN71182 ? (jforN71182 := false, true) : (l_index++, true)) && ((l_index < this.f_max))) {
            if (this.f_timeDelayHelper.isTime_1(this.f_gameTickTimeDelayHelper.f_startTime)) {
                this.f_animationInterface.paintXY_3(l_graphics, this.f_xArray[l_index + 1], this.getY_0())
            }
        }
    }
    paintThreed_1(l_graphics) {
    }
}


