; Generated Code Do Not Modify
; package org.allbinary.media.audio

class SecondaryPlayerQueueFactory extends JObject {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "SecondaryPlayerQueueFactory")
            return
        SecondaryPlayerQueueFactory.f_SINGLETON := PlayerQueue().jinit_PlayerQueue_1(4)
    }

    initFields_SecondaryPlayerQueueFactory() {
    }

    jinit_SecondaryPlayerQueueFactory_0() {
        this.jinit_JObject_0()
        this.initFields_SecondaryPlayerQueueFactory()
        return this
    }
    static getInstance_0() {
        return SecondaryPlayerQueueFactory.f_SINGLETON
    }
}


