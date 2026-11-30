; Generated Code Do Not Modify
; package org.allbinary.time

class RendererInitializedStupidTimerFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "RendererInitializedStupidTimerFactory")
            return
        RendererInitializedStupidTimerFactory.f_instance := StupidTimer().jinit_StupidTimer_0()
    }

    initFields_RendererInitializedStupidTimerFactory() {
    }

    jinit_RendererInitializedStupidTimerFactory_0() {
        this.jinit_JObject_0()
        this.initFields_RendererInitializedStupidTimerFactory()
        return this
    }
    static getInstance_0() {
        return RendererInitializedStupidTimerFactory.f_instance
    }
}


