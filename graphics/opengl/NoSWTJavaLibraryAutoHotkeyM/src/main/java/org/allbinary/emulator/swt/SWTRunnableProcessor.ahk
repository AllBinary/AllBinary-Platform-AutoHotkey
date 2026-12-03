; Generated Code Do Not Modify
; package org.allbinary.emulator.swt

class SWTRunnableProcessor extends SWTProcessor {
    static f_instanceR := JNull

    static __New() {
        if (this.Prototype.__Class != "SWTRunnableProcessor")
            return
        SWTRunnableProcessor.f_instanceR := SWTRunnableProcessor().jinit_SWTRunnableProcessor_0()
    }

    initFields_SWTRunnableProcessor() {
    }

    jinit_SWTRunnableProcessor_0() {
        this.jinit_SWTProcessor_0()
        this.initFields_SWTRunnableProcessor()
        return this
    }
    static getInstance_0() {
        return SWTRunnableProcessor.f_instanceR
    }
    process_1_EclipseDisplay(l_display) {
    }
    process_1_Display(a1) {
        return JR.superCall(SWTProcessor, this, "process_1", "process_1", a1)
    }
    process_1(a1) {
        if (JR.isA(a1, "EclipseDisplay"))
            return this.process_1_EclipseDisplay(a1)
        if (JR.isA(a1, "Display"))
            return this.process_1_Display(a1)
        return this.process_1_EclipseDisplay(a1)
    }
}


