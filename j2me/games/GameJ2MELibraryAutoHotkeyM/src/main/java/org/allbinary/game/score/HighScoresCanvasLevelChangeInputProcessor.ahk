; Generated Code Do Not Modify
; package org.allbinary.game.score

class HighScoresCanvasLevelChangeInputProcessor extends HighScoresCanvasInputProcessor {
    static jinterfaces := " UpdateMyFontInterface "
    f_displayInfoSingleton := JNull
    f_INSTRUCTIONS := JNull
    f_myFontProcessor := JNull
    f_anchor := 0
    f_fontHeight := 0

    initFields_HighScoresCanvasLevelChangeInputProcessor() {
        this.f_displayInfoSingleton := DisplayInfoSingleton.getInstance_0()
        this.f_INSTRUCTIONS := "(Right = Next Track, Left = Previous Track)"
        this.f_myFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_anchor := Anchor.f_TOP_LEFT
        this.f_fontHeight := 0
    }
    jinit_HighScoresCanvasLevelChangeInputProcessor_1(l_highScoresCanvas) {
        this.jinit_HighScoresCanvasInputProcessor_1(l_highScoresCanvas)
        this.initFields_HighScoresCanvasLevelChangeInputProcessor()
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        this.f_fontHeight := l_font.getHeight_0()
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    open_0() {
        GameKeyEventHandler.getInstance_0().addListener_1(this)
    }
    close_0() {
        GameKeyEventHandler.getInstance_0().removeListener_1(this)
    }
    update_0() {
        l_list := this.getGameKeyEventList_0()
        l_size := l_list.size_0()
        l_index := 0
        jforN79933 := true
        while ((jforN79933 ? (jforN79933 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_anyType := l_list.f_objectArray[l_index + 1]
            l_key := GameKeyEventUtil.getKey_1(l_anyType)
            if ((JR.eq(l_key, Canvas.f_RIGHT))) {
                this.getHighScoresCanvas_0().getGameInfo_0().nextGameLevel_0()
            } else if ((JR.eq(l_key, Canvas.f_LEFT))) {
                this.getHighScoresCanvas_0().getGameInfo_0().previousGameLevel_0()
            }
            this.getHighScoresCanvas_0().executeUpdate_0()
        }
        l_list.clear_0()
    }
    paint_1(l_graphics) {
        this.f_myFontProcessor.process_1(l_graphics)
        l_width := this.f_displayInfoSingleton.getLastWidth_0()
        l_topScoresWidth := ((l_graphics.getFont_0().stringWidth_1(this.f_INSTRUCTIONS) >> ((1) & 31)))
        l_graphics.drawString_4(this.f_INSTRUCTIONS, JR.i32(((l_width >> ((1) & 31))) - l_topScoresWidth), JR.i32(this.f_fontHeight * 2), this.f_anchor)
    }
}


