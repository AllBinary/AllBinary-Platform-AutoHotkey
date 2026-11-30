; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class NoButtonsTouchInputFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "NoButtonsTouchInputFactory")
            return
        NoButtonsTouchInputFactory.f_instance := BaseTouchInput().jinit_BaseTouchInput_0()
    }

    initFields_NoButtonsTouchInputFactory() {
    }

    jinit_NoButtonsTouchInputFactory_0() {
        this.jinit_JObject_0()
        this.initFields_NoButtonsTouchInputFactory()
        return this
    }
    static getInstance_0() {
        return NoButtonsTouchInputFactory.f_instance
    }
}


