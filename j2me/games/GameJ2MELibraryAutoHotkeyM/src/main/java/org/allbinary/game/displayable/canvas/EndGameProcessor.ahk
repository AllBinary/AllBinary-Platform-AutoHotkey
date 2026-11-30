; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class EndGameProcessor extends Processor {
    f_gameStateFactory := JNull
    f_gameCanvas := JNull
    f_WAIT := 0

    initFields_EndGameProcessor() {
        this.f_gameStateFactory := GameStateFactory.getInstance_0()
        this.f_WAIT := 5000
    }
    jinit_EndGameProcessor_1(l_gameCanvas) {
        this.jinit_Processor_0()
        this.initFields_EndGameProcessor()
        this.f_gameCanvas := l_gameCanvas
        return this
    }
    process_0() {
        if (this.f_gameCanvas.isHighScoreSubmitted_0()) {
            if (this.f_gameCanvas.getGameStateTimeHelper_0().isElapsedTNT_1(this.f_WAIT)) {
                if ((JR.eq(this.f_gameCanvas.getGameState_0(), this.f_gameStateFactory.f_SHOW_END_RESULT_GAME_STATE))) {
                    l_highScoresBase := this.f_gameCanvas.f_highScoresHelper
                    l_highScores := l_highScoresBase.getSelectedHighScores_0()
                    if ((!JR.eq(l_highScores, NullHighScoresSingletonFactory.getInstance_0()))) {
                        l_highScoresBase.selectHighScores_0()
                        this.f_gameCanvas.getRealHighScoresPaintable_0().setHighScores_1(l_highScores)
                        this.f_gameCanvas.setGameState_1(this.f_gameStateFactory.f_SHOW_HIGH_SCORE_GAME_STATE)
                        this.f_gameCanvas.setHighScoresPaintable_1(this.f_gameCanvas.getRealHighScoresPaintable_0())
                    }
                } else if ((JR.eq(this.f_gameCanvas.getGameState_0(), this.f_gameStateFactory.f_SHOW_HIGH_SCORE_GAME_STATE))) {
                    this.f_gameCanvas.setGameState_1(this.f_gameStateFactory.f_SHOW_END_RESULT_GAME_STATE)
                    this.f_gameCanvas.setHighScoresPaintable_1(NullPaintable.getInstance_0())
                }
            }
        }
    }
}


