; Generated Code Do Not Modify
; package org.allbinary.game.score

class HighScoresCanvasInputProcessor extends PlayerGameInput {
    f_highScoresCanvas := JNull

    initFields_HighScoresCanvasInputProcessor() {
    }
    jinit_HighScoresCanvasInputProcessor_1(l_highScoresCanvas) {
        this.jinit_PlayerGameInput_3(BasicArrayListD().jinit_BasicArrayListD_0(), BasicArrayListD().jinit_BasicArrayListD_0(), JR.i32(-(1)))
        this.initFields_HighScoresCanvasInputProcessor()
        this.f_highScoresCanvas := l_highScoresCanvas
        return this
    }
    open_0() {
    }
    close_0() {
    }
    onPressGameKeyEvent_1(l_gameKeyEvent) {
        super.onPressGameKeyEvent_1(l_gameKeyEvent)
        this.update_0()
    }
    onDownGameKeyEvent_1(l_gameKeyEvent) {
        super.onDownGameKeyEvent_1(l_gameKeyEvent)
        this.update_0()
    }
    onUpGameKeyEvent_1(l_gameKeyEvent) {
        super.onUpGameKeyEvent_1(l_gameKeyEvent)
        this.update_0()
    }
    paint_1(l_graphics) {
    }
    getHighScoresCanvas_0() {
        return this.f_highScoresCanvas
    }
}


