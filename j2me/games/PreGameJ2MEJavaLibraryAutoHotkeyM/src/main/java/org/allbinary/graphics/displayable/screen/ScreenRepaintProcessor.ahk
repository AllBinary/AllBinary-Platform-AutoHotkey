; Generated Code Do Not Modify
; package org.allbinary.graphics.displayable.screen

class ScreenRepaintProcessor extends Processor {
    f_displayable := JNull

    initFields_ScreenRepaintProcessor() {
    }
    jinit_ScreenRepaintProcessor_1(l_displayable) {
        this.jinit_Processor_0()
        this.initFields_ScreenRepaintProcessor()
        this.f_displayable := l_displayable
        return this
    }
    process_0() {
        ScreenRepaintUtil.repaint_1(this.f_displayable)
    }
}


