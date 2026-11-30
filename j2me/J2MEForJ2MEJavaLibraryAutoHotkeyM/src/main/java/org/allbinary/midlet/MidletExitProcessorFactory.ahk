; Generated Code Do Not Modify
; package org.allbinary.midlet

class MidletExitProcessorFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "MidletExitProcessorFactory")
            return
        MidletExitProcessorFactory.f_instance := MidletExitProcessorFactory().jinit_MidletExitProcessorFactory_0()
    }

    initFields_MidletExitProcessorFactory() {
    }

    jinit_MidletExitProcessorFactory_0() {
        this.jinit_JObject_0()
        this.initFields_MidletExitProcessorFactory()
        return this
    }
    static getInstance_0() {
        return MidletExitProcessorFactory.f_instance
    }
    getExitInstance_1(l_midlet) {
        if ((AppletUtil.isAppletLoader_1(l_midlet) || J2MEUtil.isJ2ME_0())) {
            return Processor.getInstance_0()
        } else {
            return MidletExitProcessor().jinit_MidletExitProcessor_1(l_midlet)
        }
    }
}


