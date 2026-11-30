; Generated Code Do Not Modify
; package org.allbinary.graphics.paint

class StatePaintableFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "StatePaintableFactory")
            return
        StatePaintableFactory.f_instance := StatePaintable().jinit_StatePaintable_0()
    }

    initFields_StatePaintableFactory() {
    }

    jinit_StatePaintableFactory_0() {
        this.jinit_JObject_0()
        this.initFields_StatePaintableFactory()
        return this
    }
    static getInstance_0() {
        return StatePaintableFactory.f_instance
    }
}


