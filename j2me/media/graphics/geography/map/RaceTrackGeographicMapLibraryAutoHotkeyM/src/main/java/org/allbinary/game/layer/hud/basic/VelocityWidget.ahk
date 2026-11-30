; Generated Code Do Not Modify
; package org.allbinary.game.layer.hud.basic

class VelocityWidget extends BasicHud {
    f_KILOMETERS_PER_HOUR_STR := JNull
    f_totalChars := 0
    f_velocity := 0
    f_maxVelocity := 0
    f_string := JNull
    f_totalDigits := 0
    f_powerOfTenVelocity := 0
    f_primitiveLongUtil := JNull
    f_offset := 0
    f_offset2 := 0

    initFields_VelocityWidget() {
        this.f_KILOMETERS_PER_HOUR_STR := [32, 107, 109, 47, 104]
        this.f_totalChars := this.f_KILOMETERS_PER_HOUR_STR.Length
        this.f_string := PrimitiveLongSingleton.getInstance_0().f_ZERO
        this.f_totalDigits := 1
        this.f_offset := 0
        this.f_offset2 := 0
    }
    jinit_VelocityWidget_4(l_powerOfTenVelocity, l_location, l_direction, l_basicColor) {
        this.jinit_BasicHud_4(l_location, l_direction, 2, l_basicColor)
        this.initFields_VelocityWidget()
        this.f_powerOfTenVelocity := l_powerOfTenVelocity
        this.f_maxVelocity := l_powerOfTenVelocity
        this.f_velocity := 0
        this.f_primitiveLongUtil := PrimitiveLongUtil.createPowerOfTen_1(l_powerOfTenVelocity)
        this.f_updateMaxHeight := 14
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        this.f_updateMaxWidth := JR.i32(l_font.getSize_0() * (JR.i32(JR.i32(5 + MathUtil.getInstance_0().getTotalDigits_1(this.f_powerOfTenVelocity)) + 1)))
        super.updateMeasurement_1(l_graphics)
        this.f_offset := JR.i32(MyFontProcessor.defaultStringWidth_2(l_font, this.f_primitiveLongUtil.getMaxDigits_0()) + MyFontProcessor.defaultStringWidth_2(l_font, 2))
        this.f_offset2 := JR.i32(JR.i32(this.f_offset - MyFontProcessor.defaultStringWidth_2(l_font, this.f_totalDigits)) - MyFontProcessor.defaultStringWidth_2(l_font, 2))
    }
    get_0() {
        return this.f_velocity
    }
    add_1(l_value) {
        this.set_1(JR.i32(this.f_velocity + l_value))
    }
    set_1(l_value) {
        l_lastVelocity := this.f_velocity
        this.f_velocity := l_value
        if ((this.f_velocity > this.f_maxVelocity)) {
            this.f_velocity := 0
        }
        if ((l_lastVelocity != this.f_velocity)) {
            this.f_string := this.f_primitiveLongUtil.getCharArray_1(JR.i32(this.f_velocity * 18))
            if (OpenGLFeatureUtil.getInstance_0().isAnyThreed_0()) {
                this.f_totalDigits := JR.i32(this.f_primitiveLongUtil.getCurrentTotalDigits_0() + 1)
            } else {
                this.f_totalDigits := this.f_primitiveLongUtil.getCurrentTotalDigits_0()
            }
            this.f_myFontProcessor := this.f_updateMyFontProcessor
        }
    }
    reduce_1(l_value) {
        this.set_1(JR.i32(this.f_velocity - l_value))
    }
    paint_1(l_graphics) {
        super.paintDXY_9(l_graphics, this.f_string, 0, this.f_totalDigits, this.f_KILOMETERS_PER_HOUR_STR, 0, this.f_totalChars, this.f_offset2, this.f_offset)
    }
}


