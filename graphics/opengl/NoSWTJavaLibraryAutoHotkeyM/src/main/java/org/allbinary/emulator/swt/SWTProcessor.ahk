; Generated Code Do Not Modify
; package org.allbinary.emulator.swt

class SWTProcessor extends JObject {
    f_runnable := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "SWTProcessor")
            return
        SWTProcessor.f_instance := SWTProcessor().jinit_SWTProcessor_0()
    }

    initFields_SWTProcessor() {
        this.f_runnable := NullRunnable.getInstance_0()
    }

    jinit_SWTProcessor_0() {
        this.jinit_JObject_0()
        this.initFields_SWTProcessor()
        return this
    }
    static getInstance_0() {
        return SWTProcessor.f_instance
    }
    process_1(l_display) {
        l_display.sleep_0()
    }
}


