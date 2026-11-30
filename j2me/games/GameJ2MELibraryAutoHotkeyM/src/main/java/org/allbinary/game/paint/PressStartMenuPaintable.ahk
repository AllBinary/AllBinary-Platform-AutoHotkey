; Generated Code Do Not Modify
; package org.allbinary.game.paint

class PressStartMenuPaintable extends Paintable {
    static jinterfaces := " UpdateMyFontInterface "
    f_displayInfo := JNull
    f_PRESS_START := JNull
    f_KEY_START := JNull
    f_MENU_START := JNull
    f_myFontProcessor := JNull
    f_startString := JNull
    f_timeDelayHelper := JNull
    f_flash := false
    f_anchor := 0
    f_beginWidth := 0
    f_line := 0

    initFields_PressStartMenuPaintable() {
        this.f_displayInfo := DisplayInfoSingleton.getInstance_0()
        this.f_PRESS_START := "Press Screen To Start"
        this.f_KEY_START := "Press or Click F2 To Begin"
        this.f_MENU_START := "Press Start From The Menu To Begin"
        this.f_myFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_startString := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_timeDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(1100)
        this.f_anchor := Anchor.f_TOP_LEFT
    }
    jinit_PressStartMenuPaintable_0() {
        this.jinit_Paintable_0()
        this.initFields_PressStartMenuPaintable()
        if (TouchScreenFactory.getInstance_0().isTouch_0()) {
            this.f_startString := this.f_PRESS_START
        } else if (AppletUtil.isAppletLoader_1(this)) {
            this.f_startString := this.f_KEY_START
        } else {
            this.f_startString := this.f_MENU_START
        }
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        this.f_beginWidth := ((l_graphics.getFont_0().stringWidth_1(this.f_startString) >> ((1) & 31)))
        this.f_line := JR.i32((JR.i32(4 * MyFontProcessor.defaultCharWidth_1(l_font))) + ((l_font.getHeight_0() >> ((1) & 31))))
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    paint_1(l_graphics) {
        if (this.f_timeDelayHelper.isTimeTNT_0()) {
            if (this.isFlash_0()) {
                this.setFlash_1(false)
            } else {
                this.setFlash_1(true)
            }
        }
        if (this.isFlash_0()) {
            this.f_myFontProcessor.process_1(l_graphics)
            l_graphics.drawString_4(this.f_startString, JR.i32(this.f_displayInfo.getLastHalfWidth_0() - this.f_beginWidth), JR.i32(this.f_displayInfo.getLastHeight_0() - this.f_line), this.f_anchor)
        }
    }
    setFlash_1(l_flash) {
        this.f_flash := l_flash
    }
    isFlash_0() {
        return this.f_flash
    }
}


