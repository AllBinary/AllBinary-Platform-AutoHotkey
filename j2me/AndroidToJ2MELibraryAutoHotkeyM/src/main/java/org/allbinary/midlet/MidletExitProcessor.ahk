; Generated Code Do Not Modify
; package org.allbinary.midlet

class MidletExitProcessor extends Processor {
    f_midlet := JNull

    initFields_MidletExitProcessor() {
    }
    jinit_MidletExitProcessor_1(l_midlet) {
        this.jinit_Processor_0()
        this.initFields_MidletExitProcessor()
        this.f_midlet := l_midlet
        return this
    }
    process_0() {
        this.f_midlet.exit_0()
    }
}


