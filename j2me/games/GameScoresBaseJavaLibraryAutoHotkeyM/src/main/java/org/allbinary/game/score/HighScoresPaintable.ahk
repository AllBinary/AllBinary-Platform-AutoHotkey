; Generated Code Do Not Modify
; package org.allbinary.game.score

class HighScoresPaintable extends Paintable {
    static jinterfaces := " ColorChangeListener UpdateMyFontInterface "
    f_displayInfoSingleton := JNull
    f_myFontProcessor := JNull
    f_basicColor := JNull
    f_highScores := JNull
    f_anchor := 0
    f_charHeight := 0

    initFields_HighScoresPaintable() {
        this.f_displayInfoSingleton := DisplayInfoSingleton.getInstance_0()
        this.f_myFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_basicColor := BasicColorFactory.getInstance_0().f_WHITE
        this.f_highScores := NullHighScoresSingletonFactory.getInstance_0()
        this.f_anchor := Anchor.f_TOP_LEFT
    }
    jinit_HighScoresPaintable_0() {
        this.jinit_Paintable_0()
        this.initFields_HighScoresPaintable()
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        this.f_charHeight := l_font.getHeight_0()
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    onEvent_1(l_eventObject) {
        l_colorChangeEvent := l_eventObject
        this.f_basicColor := l_colorChangeEvent.getBasicColorP_0()
    }
    paint_1(l_graphics) {
        this.f_myFontProcessor.process_1(l_graphics)
        l_width := this.f_displayInfoSingleton.getLastWidth_0()
        l_height := this.f_displayInfoSingleton.getLastHeight_0()
        l_graphics.setColor_1(this.getBasicColorP_0().intValue_0())
        l_heading := this.f_highScores.getHeading_0()
        l_topScoresWidth := ((l_graphics.getFont_0().stringWidth_1(l_heading) >> ((1) & 31)))
        l_charHeight := this.f_charHeight
        l_graphics.drawString_4(l_heading, JR.i32(((l_width >> ((1) & 31))) - l_topScoresWidth), l_charHeight, this.f_anchor)
        l_graphics.drawString_4(this.f_highScores.getColumnOneHeading_0(), 10, JR.i32(l_charHeight * 3), this.f_anchor)
        l_columnTwoHeading := this.f_highScores.getColumnTwoHeading_0()
        l_columnTwoHeadingWidth := l_graphics.getFont_0().stringWidth_1(l_columnTwoHeading)
        l_graphics.drawString_4(l_columnTwoHeading, JR.i32(JR.i32(l_width - 10) - l_columnTwoHeadingWidth), JR.i32(l_charHeight * 3), this.f_anchor)
        l_index := 4
        l_largestSecondColumnWidth := l_columnTwoHeadingWidth
        l_list := this.f_highScores.getList_0()
        l_size := l_list.size_0()
        l_vectorIndex := 0
        l_highScore := JNull
        while (((l_vectorIndex < l_size) && (JR.i32(l_charHeight * l_index) < JR.i32(l_height - (JR.i32(l_charHeight * 2)))))) {
            l_highScore := l_list.f_objectArray[l_vectorIndex + 1]
            l_nextScoreWidth := l_graphics.getFont_0().stringWidth_1(l_highScore.getScoreString_0())
            if ((l_nextScoreWidth > l_largestSecondColumnWidth)) {
                l_largestSecondColumnWidth := l_nextScoreWidth
            }
            l_vectorIndex++
        }
        l_vectorIndex := 0
        while (((l_vectorIndex < l_size) && (JR.i32(l_charHeight * l_index) < JR.i32(l_height - (JR.i32(l_charHeight * 2)))))) {
            l_highScore := l_list.f_objectArray[l_vectorIndex + 1]
            l_graphics.drawString_4(l_highScore.getName_0(), 10, JR.i32(l_charHeight * l_index), this.f_anchor)
            l_graphics.drawString_4(l_highScore.getScoreString_0(), JR.i32(JR.i32(l_width - 10) - l_largestSecondColumnWidth), JR.i32(l_charHeight * l_index), this.f_anchor)
            l_index++
            l_vectorIndex++
        }
    }
    setBasicColorP_1(l_basicColor) {
        this.f_basicColor := l_basicColor
    }
    getBasicColorP_0() {
        return this.f_basicColor
    }
    setHighScores_1(l_highScores) {
        this.f_highScores := l_highScores
    }
}


