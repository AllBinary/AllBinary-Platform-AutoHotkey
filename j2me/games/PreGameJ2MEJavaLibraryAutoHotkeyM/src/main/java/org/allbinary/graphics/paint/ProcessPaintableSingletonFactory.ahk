; Generated Code Do Not Modify
; package org.allbinary.graphics.paint

class ProcessPaintableSingletonFactory extends JObject {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "ProcessPaintableSingletonFactory")
            return
        ProcessPaintableSingletonFactory.f_SINGLETON := ProcessPaintable().jinit_ProcessPaintable_0()
    }

    initFields_ProcessPaintableSingletonFactory() {
    }
    jinit_ProcessPaintableSingletonFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ProcessPaintableSingletonFactory()
        return this
    }
    static getInstance_0() {
        return ProcessPaintableSingletonFactory.f_SINGLETON
    }
}


