; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class EndLevelIntermissionProcessor extends Processor {
    f_gameCanvas := JNull

    initFields_EndLevelIntermissionProcessor() {
    }
    jinit_EndLevelIntermissionProcessor_1(l_gameCanvas) {
        this.jinit_Processor_0()
        this.initFields_EndLevelIntermissionProcessor()
        this.f_gameCanvas := l_gameCanvas
        return this
    }
    process_0() {
        this.f_gameCanvas.processEndLevelIntermissionGameState_0()
    }
}


