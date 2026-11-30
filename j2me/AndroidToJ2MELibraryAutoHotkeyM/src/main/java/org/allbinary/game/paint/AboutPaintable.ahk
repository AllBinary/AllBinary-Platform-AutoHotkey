; Generated Code Do Not Modify
; package org.allbinary.game.paint

class AboutPaintable extends Paintable {
    static jinterfaces := " UpdateMyFontInterface "
    f_displayInfoSingleton := JNull
    f_ABOUT := JNull
    f_info_0 := JNull
    f_developers_0 := JNull
    f_paintableArray := JNull
    f_myFontProcessor := JNull
    f_charHeight := 0
    f_aboutBeginWidth := 0
    f_infoBeginWidth := JNull
    f_developersBeginWidth := JNull
    f_anchor := 0

    initFields_AboutPaintable() {
        this.f_displayInfoSingleton := DisplayInfoSingleton.getInstance_0()
        this.f_ABOUT := CanvasStrings.getInstance_0().f_ABOUT
        this.f_paintableArray := [this]
        this.f_myFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_anchor := Anchor.f_TOP_LEFT
    }
    static getInstance_2(l_info, l_developers) {
        return AboutPaintable().jinit_AboutPaintable_2(l_info, l_developers)
    }
    jinit_AboutPaintable_2(l_info, l_developers) {
        this.jinit_Paintable_0()
        this.initFields_AboutPaintable()
        this.f_info_0 := l_info
        this.f_infoBeginWidth := JR.newArray(this.f_info_0.Length, 0)
        this.f_developers_0 := l_developers
        this.f_developersBeginWidth := JR.newArray(this.f_developers_0.Length, 0)
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        this.f_charHeight := l_font.getHeight_0()
        this.f_aboutBeginWidth := ((l_font.stringWidth_1(this.f_ABOUT) >> ((1) & 31)))
        l_infoSize := this.f_info_0.Length
        l_index := 0
        jforN70389 := true
        while ((jforN70389 ? (jforN70389 := false, true) : (l_index++, true)) && ((l_index < l_infoSize))) {
            this.f_infoBeginWidth[l_index + 1] := ((l_font.stringWidth_1(this.f_info_0[l_index + 1]) >> ((1) & 31)))
        }
        l_size := this.f_developers_0.Length
        l_index := 0
        jforN70599 := true
        while ((jforN70599 ? (jforN70599 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            this.f_developersBeginWidth[l_index + 1] := ((l_font.stringWidth_1(this.f_developers_0[l_index + 1]) >> ((1) & 31)))
        }
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    getPaintableArrayInstance_0() {
        return this.f_paintableArray
    }
    paint_1(l_graphics) {
        this.f_myFontProcessor.process_1(l_graphics)
        l_halfWidth := this.f_displayInfoSingleton.getLastHalfWidth_0()
        l_graphics.drawString_4(this.f_ABOUT, JR.i32(l_halfWidth - this.f_aboutBeginWidth), JR.i32(2 * this.f_charHeight), this.f_anchor)
        l_infoSize := this.f_info_0.Length
        l_index := 0
        jforN71132 := true
        while ((jforN71132 ? (jforN71132 := false, true) : (l_index++, true)) && ((l_index < l_infoSize))) {
            l_graphics.drawString_4(this.f_info_0[l_index + 1], JR.i32(l_halfWidth - this.f_infoBeginWidth[l_index + 1]), JR.i32((JR.i32(4 + l_index)) * this.f_charHeight), this.f_anchor)
        }
        l_size := this.f_developers_0.Length
        l_index := 0
        jforN71385 := true
        while ((jforN71385 ? (jforN71385 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_graphics.drawString_4(this.f_developers_0[l_index + 1], JR.i32(l_halfWidth - this.f_developersBeginWidth[l_index + 1]), JR.i32((JR.i32(JR.i32(5 + l_infoSize) + l_index)) * this.f_charHeight), this.f_anchor)
        }
    }
}


