; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.hud.basic.score

class ScoreHudWidget extends NumberStringHud {

    initFields_ScoreHudWidget() {
    }
    static getInstance_3(l_maxscore, l_location, l_direction) {
        return ScoreHudWidget().jinit_ScoreHudWidget_5(l_maxscore, l_location, l_direction, 2, BasicColorFactory.getInstance_0().f_GREY)
    }
    jinit_ScoreHudWidget_5(l_maxscore, l_location, l_direction, l_bufferZone, l_basicColor) {
        this.jinit_NumberStringHud_6("Pts ", l_maxscore, l_location, l_direction, l_bufferZone, l_basicColor)
        this.initFields_ScoreHudWidget()
        this.f_updateMaxHeight := 14
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        this.f_updateMaxWidth := JR.i32(l_font.getSize_0() * 5)
        super.updateMeasurement_1(l_graphics)
    }
}


