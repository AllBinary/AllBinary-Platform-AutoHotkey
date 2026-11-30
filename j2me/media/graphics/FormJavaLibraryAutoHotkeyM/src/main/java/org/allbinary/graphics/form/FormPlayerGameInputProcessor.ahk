; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class FormPlayerGameInputProcessor extends Processor {
    f_playerGameInputCompositeInterface := JNull

    initFields_FormPlayerGameInputProcessor() {
    }
    jinit_FormPlayerGameInputProcessor_1(l_playerGameInputCompositeInterface) {
        this.jinit_Processor_0()
        this.initFields_FormPlayerGameInputProcessor()
        this.f_playerGameInputCompositeInterface := l_playerGameInputCompositeInterface
        return this
    }
    process_0() {
        this.f_playerGameInputCompositeInterface.getPlayerGameInput_0().update_0()
    }
}


