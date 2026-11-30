; Generated Code Do Not Modify
; package org.allbinary.game.paint

class FullScreenPaintable extends Paintable {
    static jinterfaces := " UpdateMyFontInterface "
    f_displayInfo := JNull
    f_myFontProcessor := JNull
    f_FULLSCREEN_TEXT := JNull
    f_anchor := 0
    f_Y := 0
    f_beginWidth := 0

    initFields_FullScreenPaintable() {
        this.f_displayInfo := DisplayInfoSingleton.getInstance_0()
        this.f_myFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_FULLSCREEN_TEXT := "F11 - Toggle Fullscreen"
        this.f_anchor := Anchor.f_TOP_LEFT
    }
    static getInstance_0() {
        return FullScreenPaintable().jinit_FullScreenPaintable_0()
    }
    jinit_FullScreenPaintable_0() {
        this.jinit_Paintable_0()
        this.initFields_FullScreenPaintable()
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        this.f_Y := JR.i32(4 * l_font.getHeight_0())
        this.f_beginWidth := ((l_font.stringWidth_1(this.f_FULLSCREEN_TEXT) >> ((1) & 31)))
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    paint_1(l_graphics) {
        this.f_myFontProcessor.process_1(l_graphics)
        l_halfWidth := this.f_displayInfo.getLastHalfWidth_0()
        l_height := this.f_displayInfo.getLastHeight_0()
        l_graphics.drawString_4(this.f_FULLSCREEN_TEXT, JR.i32(l_halfWidth - this.f_beginWidth), JR.i32(l_height - this.f_Y), this.f_anchor)
    }
}


