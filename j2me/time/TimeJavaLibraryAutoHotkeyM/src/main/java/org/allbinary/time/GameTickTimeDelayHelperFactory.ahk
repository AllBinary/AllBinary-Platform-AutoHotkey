; Generated Code Do Not Modify
; package org.allbinary.time

class GameTickTimeDelayHelperFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameTickTimeDelayHelperFactory")
            return
        GameTickTimeDelayHelperFactory.f_instance := GameTickTimeDelayHelper().jinit_GameTickTimeDelayHelper_1(JR.i32(-(1)))
    }

    initFields_GameTickTimeDelayHelperFactory() {
    }
    static getInstance_0() {
        return GameTickTimeDelayHelperFactory.f_instance
    }
    jinit_GameTickTimeDelayHelperFactory_0() {
        this.jinit_JObject_0()
        this.initFields_GameTickTimeDelayHelperFactory()
        return this
    }
}


