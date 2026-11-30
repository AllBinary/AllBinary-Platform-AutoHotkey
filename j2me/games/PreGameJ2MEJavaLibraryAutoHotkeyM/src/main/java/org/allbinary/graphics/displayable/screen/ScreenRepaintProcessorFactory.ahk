; Generated Code Do Not Modify
; package org.allbinary.graphics.displayable.screen

class ScreenRepaintProcessorFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ScreenRepaintProcessorFactory")
            return
        ScreenRepaintProcessorFactory.f_instance := ScreenRepaintProcessorFactory().jinit_ScreenRepaintProcessorFactory_0()
    }

    initFields_ScreenRepaintProcessorFactory() {
    }
    static getInstance_0() {
        return ScreenRepaintProcessorFactory.f_instance
    }
    jinit_ScreenRepaintProcessorFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ScreenRepaintProcessorFactory()
        return this
    }
    create_1(l_displayable) {
        if ((!J2MEUtil.isJ2ME_0())) {
            return ScreenRepaintProcessor().jinit_ScreenRepaintProcessor_1(l_displayable)
        } else {
            return Processor.getInstance_0()
        }
    }
}


