; Generated Code Do Not Modify
; package org.allbinary.graphics.paint

class SimpleTextPaintable extends Paintable {
    static jinterfaces := " UpdateMyFontInterface "
    f_displayInfoSingleton := JNull
    f_updateMyFontProcessor := JNull
    f_myFontProcessor := JNull
    f_text := JNull
    f_basicColor := JNull
    f_topScoresWidth := 0
    f_fontHeight := 0
    f_anchor := 0

    initFields_SimpleTextPaintable() {
        this.f_displayInfoSingleton := DisplayInfoSingleton.getInstance_0()
        this.f_updateMyFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_myFontProcessor := this.f_updateMyFontProcessor
        this.f_topScoresWidth := 0
        this.f_fontHeight := 0
        this.f_anchor := Anchor.f_TOP_LEFT
    }
    jinit_SimpleTextPaintable_2(l_text, l_basicColor) {
        this.jinit_Paintable_0()
        this.initFields_SimpleTextPaintable()
        this.f_text := l_text
        this.f_basicColor := l_basicColor
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        this.f_topScoresWidth := ((l_font.stringWidth_1(this.f_text) >> ((1) & 31)))
        this.f_fontHeight := l_font.getHeight_0()
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    paint_1(l_graphics) {
        this.f_myFontProcessor.process_1(l_graphics)
        l_width := this.f_displayInfoSingleton.getLast_0()[this.f_displayInfoSingleton.f_WIDTH + 1]
        l_graphics.setColor_1(this.getBasicColorP_0().intValue_0())
        l_graphics.drawString_4(this.f_text, JR.i32(((l_width >> ((1) & 31))) - this.f_topScoresWidth), this.f_fontHeight, this.f_anchor)
    }
    setBasicColorP_1(l_basicColor) {
        this.f_basicColor := l_basicColor
    }
    getBasicColorP_0() {
        return this.f_basicColor
    }
    setText_1(l_text) {
        this.f_text := l_text
        this.f_myFontProcessor := this.f_updateMyFontProcessor
    }
    getText_0() {
        return this.f_text
    }
}


