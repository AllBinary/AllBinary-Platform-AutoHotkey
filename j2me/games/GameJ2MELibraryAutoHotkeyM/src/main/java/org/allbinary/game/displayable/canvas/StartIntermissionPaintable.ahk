; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class StartIntermissionPaintable extends InitUpdatePaintable {
    static jinterfaces := " UpdateMyFontInterface "
    f_fontDebugFactory := JNull
    f_basicSetColorUtil := JNull
    f_gameCanvas := JNull
    f_stringArray := JNull
    f_fontSize := 0
    f_font := JNull
    f_lastWidth := JNull
    f_updateMyFontProcessor := JNull
    f_myFontProcessor := JNull
    f_basicColor := JNull
    f_color := 0
    f_lineYOffsetArray := JNull
    f_hasChanged := false
    f_anchor := 0
    f_fontHeightP := 0
    f_BEGIN_LEVEL := JNull
    f_EMPTY_STRING := JNull

    initFields_StartIntermissionPaintable() {
        this.f_fontDebugFactory := FontDebugFactory.getInstance_0()
        this.f_basicSetColorUtil := BasicColorSetUtil.getInstance_0()
        this.f_updateMyFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_myFontProcessor := this.f_updateMyFontProcessor
        this.f_basicColor := BasicColorFactory.getInstance_0().f_BLACK
        this.f_lineYOffsetArray := NullUtil.getInstance_0().f_NULL_INT_ARRAY
        this.f_hasChanged := true
        this.f_anchor := Anchor.f_TOP_LEFT
        this.f_BEGIN_LEVEL := "Begin Level "
        this.f_EMPTY_STRING := StringUtil.getInstance_0().f_EMPTY_STRING
    }
    jinit_StartIntermissionPaintable_4(l_gameCanvas, l_stringArray, l_basicColor, l_font) {
        this.jinit_InitUpdatePaintable_0()
        this.initFields_StartIntermissionPaintable()
        this.f_gameCanvas := l_gameCanvas
        this.f_stringArray := l_stringArray
        this.f_lastWidth := JR.newArray(this.f_stringArray.Length, 0)
        this.setBasicColorP_1(l_basicColor)
        this.f_color := l_basicColor.intValue_0()
        this.f_fontSize := l_font.getSize_0()
        this.f_font := l_font
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        this.f_fontHeightP := l_font.getHeight_0()
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    paint_1(l_graphics) {
        this.f_myFontProcessor.process_1(l_graphics)
        l_existingFont := l_graphics.getFont_0()
        this.f_fontDebugFactory.setFont_2(this.f_font, l_graphics)
        l_displayInfo := DisplayInfoSingleton.getInstance_0()
        this.f_basicSetColorUtil.setBasicColorP3_3(l_graphics, this.f_basicColor, this.f_color)
        l_beginWidth := 0
        l_index := JR.i32(this.f_lineYOffsetArray.Length - 1)
        jforN83728 := true
        while ((jforN83728 ? (jforN83728 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            if (this.f_hasChanged) {
                this.f_lastWidth[l_index + 1] := ((l_graphics.getFont_0().stringWidth_1(this.f_stringArray[l_index + 1]) >> ((1) & 31)))
            }
            l_beginWidth := this.f_lastWidth[l_index + 1]
            l_graphics.drawString_4(this.f_stringArray[l_index + 1], JR.i32(l_displayInfo.getLastHalfWidth_0() - l_beginWidth), JR.i32(l_displayInfo.getLastHalfHeight_0() - this.f_lineYOffsetArray[l_index + 1]), this.f_anchor)
        }
        this.f_hasChanged := false
        this.f_fontDebugFactory.setFont_2(l_existingFont, l_graphics)
    }
    update_0() {
        l_level := this.f_gameCanvas.getLayerManager_0().getGameInfo_0().getCurrentLevel_0()
        this.f_stringArray[1] := StringMaker().jinit_StringMaker_0().append_1(this.f_BEGIN_LEVEL).appendint_1(l_level).toString_0()
        l_index := JR.i32(this.f_stringArray.Length - 1)
        jforN84475 := true
        while ((jforN84475 ? (jforN84475 := false, true) : (l_index--, true)) && ((l_index >= 1))) {
            this.f_stringArray[l_index + 1] := this.f_EMPTY_STRING
        }
    }
    setBasicColorP_1(l_basicColor) {
        this.f_basicColor := l_basicColor
    }
    getBasicColorP_0() {
        return this.f_basicColor
    }
}


