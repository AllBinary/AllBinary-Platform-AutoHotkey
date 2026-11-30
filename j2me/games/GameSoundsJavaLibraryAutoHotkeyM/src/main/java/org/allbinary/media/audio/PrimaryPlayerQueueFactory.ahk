; Generated Code Do Not Modify
; package org.allbinary.media.audio

class PrimaryPlayerQueueFactory extends JObject {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "PrimaryPlayerQueueFactory")
            return
        PrimaryPlayerQueueFactory.f_SINGLETON := PlayerQueue().jinit_PlayerQueue_1(4)
    }

    initFields_PrimaryPlayerQueueFactory() {
    }

    jinit_PrimaryPlayerQueueFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PrimaryPlayerQueueFactory()
        return this
    }
    static getInstance_0() {
        return PrimaryPlayerQueueFactory.f_SINGLETON
    }
}


