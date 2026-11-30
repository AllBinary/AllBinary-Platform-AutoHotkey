; Generated Code Do Not Modify
; package org.allbinary.logic.math

class ScaleFactorFactory extends JObject {
    f_DEFAULT_SCALE_FACTOR := 0
    f_DEFAULT_SCALE_VALUE := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ScaleFactorFactory")
            return
        ScaleFactorFactory.f_instance := ScaleFactorFactory().jinit_ScaleFactorFactory_0()
    }

    initFields_ScaleFactorFactory() {
        this.f_DEFAULT_SCALE_FACTOR := 10
        this.f_DEFAULT_SCALE_VALUE := 1024
    }

    jinit_ScaleFactorFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ScaleFactorFactory()
        return this
    }
    static getInstance_0() {
        return ScaleFactorFactory.f_instance
    }
}


