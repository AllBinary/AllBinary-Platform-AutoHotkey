; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.hud.basic.time

class TimeHudWidget extends BasicHud {
    f_TIME_STRING := JNull
    f_TIME_CHAR_ARRAY := JNull
    f_offset := 0
    f_string := JNull
    f_totalDigits := 0
    f_timer := JNull

    initFields_TimeHudWidget() {
        this.f_TIME_STRING := "Time "
        this.f_TIME_CHAR_ARRAY := [84, 105, 109, 101, 32]
        this.f_string := PrimitiveLongSingleton.getInstance_0().f_ZERO
        this.f_totalDigits := 1
    }
    static getInstance_4(l_location, l_direction, l_basicColor, l_timer) {
        return TimeHudWidget().jinit_TimeHudWidget_5(l_location, l_direction, 2, l_basicColor, l_timer)
    }
    jinit_TimeHudWidget_5(l_location, l_direction, l_bufferZone, l_basicColor, l_timer) {
        this.jinit_BasicHud_4(l_location, l_direction, l_bufferZone, l_basicColor)
        this.initFields_TimeHudWidget()
        this.f_timer := l_timer
        this.set_0()
        this.f_updateMaxHeight := 14
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        this.f_updateMaxWidth := JR.i32(l_font.getSize_0() * 5)
        this.f_offset := JR.i32(l_font.stringWidth_1(this.f_TIME_STRING) + MyFontProcessor.defaultStringWidth_2(l_font, 3))
        super.updateMeasurement_1(l_graphics)
    }
    update_0() {
        this.f_timer.update_0()
        this.set_0()
    }
    set_0() {
        this.f_string := this.f_timer.getTimeChars_0()
        this.f_totalDigits := this.f_timer.getCurrentTotalDigits_0()
    }
    getTimer_0() {
        return this.f_timer
    }
    paint_1(l_graphics) {
        super.paintDX_8(l_graphics, this.f_TIME_CHAR_ARRAY, 0, this.f_TIME_CHAR_ARRAY.Length, this.f_string, 0, this.f_totalDigits, this.f_offset)
    }
}


