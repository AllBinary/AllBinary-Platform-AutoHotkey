; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class StartIntermissionProcessor extends Processor {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_gameCanvas := JNull
    f_WAIT := 0

    initFields_StartIntermissionProcessor() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_WAIT := 5000
    }
    jinit_StartIntermissionProcessor_1(l_gameCanvas) {
        this.jinit_Processor_0()
        this.initFields_StartIntermissionProcessor()
        this.f_gameCanvas := l_gameCanvas
        return this
    }
    process_0() {
        if (this.f_gameCanvas.getStartIntermissionInterface_0().getTimeDelayHelper_0().isElapsedTNT_1(this.f_WAIT)) {
            this.f_logUtil.putF_3("Intermission End", this, this.f_commonStrings.f_PROCESS)
            this.f_gameCanvas.getStartIntermissionInterface_0().setEnabled_1(false)
        }
    }
}


