; Generated Code Do Not Modify
; package org.allbinary.animation.transition.shake

class ShakeEventFactory extends JObject {
    f_MICRO := JNull
    f_SMALL := JNull
    f_MEDIUM := JNull
    f_LARGE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ShakeEventFactory")
            return
        ShakeEventFactory.f_instance := ShakeEventFactory().jinit_ShakeEventFactory_0()
    }

    initFields_ShakeEventFactory() {
        this.f_MICRO := ShakeEvent().jinit_ShakeEvent_0()
        this.f_SMALL := ShakeEvent().jinit_ShakeEvent_0()
        this.f_MEDIUM := ShakeEvent().jinit_ShakeEvent_0()
        this.f_LARGE := ShakeEvent().jinit_ShakeEvent_0()
    }

    jinit_ShakeEventFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ShakeEventFactory()
        return this
    }
    static getInstance_0() {
        return ShakeEventFactory.f_instance
    }
    init_0() {
    }
}


