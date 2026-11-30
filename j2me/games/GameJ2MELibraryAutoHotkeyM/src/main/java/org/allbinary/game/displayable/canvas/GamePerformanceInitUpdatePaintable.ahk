; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class GamePerformanceInitUpdatePaintable extends InitUpdatePaintable {
    static jinterfaces := " UpdateMyFontInterface "
    f_halfHeight := 0
    f_yArray := JNull
    f_myFontProcessor := JNull
    f_baseRefreshHelperCharArray := JNull
    f_defaultStringWidth := 0
    f_RED := 0

    initFields_GamePerformanceInitUpdatePaintable() {
        this.f_halfHeight := DisplayInfoSingleton.getInstance_0().getLastHalfHeight_0()
        this.f_yArray := [JR.i32(this.f_halfHeight + 30), JR.i32(this.f_halfHeight + 30), JR.i32(JR.i32(this.f_halfHeight + 30) + 15), JR.i32(JR.i32(this.f_halfHeight + 30) + 15), JR.i32(JR.i32(this.f_halfHeight + 30) + 30), JR.i32(JR.i32(this.f_halfHeight + 30) + 30), JR.i32(JR.i32(this.f_halfHeight + 30) + 45), JR.i32(JR.i32(this.f_halfHeight + 30) + 45)]
        this.f_myFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_baseRefreshHelperCharArray := JR.newArray2(0, 0, 0)
        this.f_RED := BasicColorFactory.getInstance_0().f_RED.intValue_0()
    }

    jinit_GamePerformanceInitUpdatePaintable_0() {
        this.jinit_InitUpdatePaintable_0()
        this.initFields_GamePerformanceInitUpdatePaintable()
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        this.f_defaultStringWidth := MyFontProcessor.defaultStringWidth_2(l_font, 2)
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    init_0() {
    }
    update_0() {
        this.f_baseRefreshHelperCharArray := GameStatisticsFactory.getInstance_0().to2DCharArray_0()
    }
    paint_1(l_graphics) {
        this.f_myFontProcessor.process_1(l_graphics)
        l_graphics.setColor_1(this.f_RED)
        l_charArray := JNull
        l_charArray2 := JNull
        l_size2 := 0
        l_size3 := 0
        l_size := JR.i32(this.f_baseRefreshHelperCharArray.Length - 2)
        l_index := l_size
        jforN71247 := true
        while ((jforN71247 ? (jforN71247 := false, true) : (l_index := JR.i32(l_index - 2), true)) && ((l_index >= 0))) {
            l_charArray := this.f_baseRefreshHelperCharArray[l_index + 1]
            l_charArray2 := this.f_baseRefreshHelperCharArray[JR.i32(l_index + 1) + 1]
            l_size2 := l_charArray.Length
            l_size3 := l_charArray2.Length
            l_graphics.drawChars_6(l_charArray, 0, l_size2, 0, this.f_yArray[l_index + 1], 0)
            l_graphics.drawChars_6(l_charArray2, 0, l_size3, JR.i32(l_size2 * this.f_defaultStringWidth), this.f_yArray[JR.i32(l_index + 1) + 1], 0)
        }
    }
}


