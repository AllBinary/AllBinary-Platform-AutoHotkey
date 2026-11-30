; Generated Code Do Not Modify
; package org.allbinary.game.paint.help

class HelpPaintable extends Paintable {
    static jinterfaces := " UpdateMyFontInterface "
    f_displayInfo := JNull
    f_updateMyFontProcessor := JNull
    f_myFontProcessor := JNull
    f_anchor := 0
    f_title := JNull
    f_inputInfo := JNull
    f_basicColor := JNull
    f_titleBeginWidth := 0
    f_beginWidthArray := JNull
    f_charHeight := 0

    initFields_HelpPaintable() {
        this.f_displayInfo := DisplayInfoSingleton.getInstance_0()
        this.f_updateMyFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_myFontProcessor := this.f_updateMyFontProcessor
        this.f_anchor := Anchor.f_TOP_LEFT
        this.f_inputInfo := StringUtil.getInstance_0().getArrayInstance_0()
        this.f_beginWidthArray := NullUtil.getInstance_0().f_NULL_INT_ARRAY
    }
    jinit_HelpPaintable_3(l_title, l_backgroundBasicColor, l_basicColor) {
        this.jinit_Paintable_0()
        this.initFields_HelpPaintable()
        this.f_title := l_title
        this.f_basicColor := l_basicColor
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        this.f_titleBeginWidth := ((l_font.stringWidth_1(this.f_title) >> ((1) & 31)))
        this.f_charHeight := l_font.getHeight_0()
        l_size := this.f_inputInfo.Length
        l_index := 0
        jforN70496 := true
        while ((jforN70496 ? (jforN70496 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            this.f_beginWidthArray[l_index + 1] := ((l_font.stringWidth_1(this.f_inputInfo[l_index + 1]) >> ((1) & 31)))
        }
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    setInputInfoP_1(l_inputInfo) {
        this.f_inputInfo := l_inputInfo
        this.f_beginWidthArray := JR.newArray(this.f_inputInfo.Length, 0)
        this.f_myFontProcessor := this.f_updateMyFontProcessor
    }
    paint_1(l_graphics) {
        this.f_myFontProcessor.process_1(l_graphics)
        l_halfWidth := this.f_displayInfo.getLastHalfWidth_0()
        l_graphics.setColor_1(this.f_basicColor.intValue_0())
        l_graphics.drawString_4(this.f_title, JR.i32(l_halfWidth - this.f_titleBeginWidth), this.f_charHeight, this.f_anchor)
        l_size := this.f_inputInfo.Length
        l_index := 0
        jforN71186 := true
        while ((jforN71186 ? (jforN71186 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_graphics.drawString_4(this.f_inputInfo[l_index + 1], JR.i32(l_halfWidth - this.f_beginWidthArray[l_index + 1]), JR.i32((JR.i32(l_index + 3)) * this.f_charHeight), this.f_anchor)
        }
    }
}


