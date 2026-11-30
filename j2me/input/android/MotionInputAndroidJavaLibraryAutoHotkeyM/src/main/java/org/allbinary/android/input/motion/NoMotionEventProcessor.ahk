; Generated Code Do Not Modify
; package org.allbinary.android.input.motion

class NoMotionEventProcessor extends MotionEventProcessor {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "NoMotionEventProcessor")
            return
        NoMotionEventProcessor.f_SINGLETON := MotionEventProcessor().jinit_MotionEventProcessor_0()
    }

    initFields_NoMotionEventProcessor() {
    }

    jinit_NoMotionEventProcessor_0() {
        this.jinit_MotionEventProcessor_0()
        this.initFields_NoMotionEventProcessor()
        return this
    }
    static getInstance_0() {
        return NoMotionEventProcessor.f_SINGLETON
    }
}


