; Generated Code Do Not Modify
; package org.allbinary.media

class AllBinaryVisualDebugVibration extends AllBinaryVibrationME {
    static jinterfaces := " UpdateMyFontInterface "
    f_displayInfoSingleton := JNull
    f_timeDelayHelper := JNull
    f_VIBRATING := JNull
    f_myFontProcessor := JNull
    f_anchor := 0
    f_width := 0

    initFields_AllBinaryVisualDebugVibration() {
        this.f_displayInfoSingleton := DisplayInfoSingleton.getInstance_0()
        this.f_timeDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(JInteger.f_MAX_VALUE)
        this.f_VIBRATING := "Vibrating"
        this.f_myFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_anchor := Anchor.f_TOP_LEFT
    }

    jinit_AllBinaryVisualDebugVibration_0() {
        this.jinit_AllBinaryVibrationME_0()
        this.initFields_AllBinaryVisualDebugVibration()
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        this.f_width := l_font.stringWidth_1(this.f_VIBRATING)
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    vibrate_3(l_duration, l_type, l_volume) {
        this.f_timeDelayHelper.f_delay := l_duration
    }
    paint_1(l_graphics) {
        if (this.f_timeDelayHelper.isTimeTNT_0()) {
            this.f_timeDelayHelper.f_delay := JInteger.f_MAX_VALUE
            this.f_myFontProcessor.process_1(l_graphics)
            l_graphics.drawString_4(this.f_VIBRATING, JR.i32(this.f_displayInfoSingleton.getLastHalfWidth_0() - ((this.f_width >> ((1) & 31)))), 0, this.f_anchor)
        }
    }
}


