; Generated Code Do Not Modify
; package org.allbinary.emulator.swt

class SWTProcessorUtil extends JObject {
    f_swtProcessor := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "SWTProcessorUtil")
            return
        SWTProcessorUtil.f_instance := SWTProcessorUtil().jinit_SWTProcessorUtil_0()
    }

    initFields_SWTProcessorUtil() {
        this.f_swtProcessor := SWTProcessor.getInstance_0()
    }

    jinit_SWTProcessorUtil_0() {
        this.jinit_JObject_0()
        this.initFields_SWTProcessorUtil()
        return this
    }
    static getInstance_0() {
        return SWTProcessorUtil.f_instance
    }
}


