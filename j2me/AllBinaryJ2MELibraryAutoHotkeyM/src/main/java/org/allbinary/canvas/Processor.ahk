; Generated Code Do Not Modify
; package org.allbinary.canvas

class Processor extends JObject {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "Processor")
            return
        Processor.f_SINGLETON := Processor().jinit_Processor_0()
    }

    initFields_Processor() {
    }

    jinit_Processor_0() {
        this.jinit_JObject_0()
        this.initFields_Processor()
        return this
    }
    static getInstance_0() {
        return Processor.f_SINGLETON
    }
    process_0() {
    }
    processt_1(l_timeDelta) {
    }
}


