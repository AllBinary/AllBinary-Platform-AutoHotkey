; Generated Code Do Not Modify
; package org.allbinary.game.paint

class OwnershipPaintable extends Paintable {
    static jinterfaces := " UpdateMyFontInterface "
    f_logUtil := JNull
    f_displayInfo := JNull
    f_myFontProcessor := JNull
    f_COPYRIGHT := JNull
    f_basicColor := JNull
    f_color := 0
    f_anchor := 0
    f_COPYRIGHT_Y := 0
    f_beginWidth := 0

    initFields_OwnershipPaintable() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_displayInfo := DisplayInfoSingleton.getInstance_0()
        this.f_myFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_COPYRIGHT := "AllBinary Copyright (c) 2011"
        this.f_basicColor := BasicColorFactory.getInstance_0().f_WHITE
        this.f_color := this.f_basicColor.intValue_0()
        this.f_anchor := Anchor.f_TOP_LEFT
    }
    static getInstance_0() {
        return OwnershipPaintable().jinit_OwnershipPaintable_0()
    }
    jinit_OwnershipPaintable_0() {
        this.jinit_Paintable_0()
        this.initFields_OwnershipPaintable()
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        this.f_COPYRIGHT_Y := JR.i32(2 * l_font.getHeight_0())
        this.f_beginWidth := ((l_font.stringWidth_1(this.f_COPYRIGHT) >> ((1) & 31)))
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    setBasicColorP_1(l_basicColor) {
        this.f_basicColor := l_basicColor
        this.f_color := l_basicColor.intValue_0()
    }
    getBasicColorP_0() {
        return this.f_basicColor
    }
    paint_1(l_graphics) {
        this.f_myFontProcessor.process_1(l_graphics)
        l_graphics.setColor_1(this.f_color)
        l_halfWidth := this.f_displayInfo.getLastHalfWidth_0()
        l_height := this.f_displayInfo.getLastHeight_0()
        l_graphics.drawString_4(this.f_COPYRIGHT, JR.i32(l_halfWidth - this.f_beginWidth), JR.i32(l_height - this.f_COPYRIGHT_Y), this.f_anchor)
    }
}


