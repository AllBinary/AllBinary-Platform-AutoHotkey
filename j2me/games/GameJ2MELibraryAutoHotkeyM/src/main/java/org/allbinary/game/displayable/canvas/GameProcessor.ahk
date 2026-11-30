; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class GameProcessor extends Processor {
    f_gameCanvas := JNull

    initFields_GameProcessor() {
    }
    jinit_GameProcessor_1(l_gameCanvas) {
        this.jinit_Processor_0()
        this.initFields_GameProcessor()
        this.f_gameCanvas := l_gameCanvas
        return this
    }
    process_0() {
        this.f_gameCanvas.processPlayingGame_0()
    }
}


