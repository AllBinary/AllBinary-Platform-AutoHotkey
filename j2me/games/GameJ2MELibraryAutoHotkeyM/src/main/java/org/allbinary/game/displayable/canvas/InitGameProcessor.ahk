; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class InitGameProcessor extends Processor {
    f_gameCanvas := JNull

    initFields_InitGameProcessor() {
    }
    jinit_InitGameProcessor_1(l_gameCanvas) {
        this.jinit_Processor_0()
        this.initFields_InitGameProcessor()
        this.f_gameCanvas := l_gameCanvas
        return this
    }
    process_0() {
        if (ProgressCanvasFactory.getInstance_0().isInGame_0()) {
            this.f_gameCanvas.setProcessGameProcessorInit_0()
        }
    }
}


