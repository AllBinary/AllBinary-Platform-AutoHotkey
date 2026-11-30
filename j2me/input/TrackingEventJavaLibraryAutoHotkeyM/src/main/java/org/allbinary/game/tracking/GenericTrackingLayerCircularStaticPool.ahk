; Generated Code Do Not Modify
; package org.allbinary.game.tracking

class GenericTrackingLayerCircularStaticPool extends AllBinaryLayerCircularPool {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "GenericTrackingLayerCircularStaticPool")
            return
        GenericTrackingLayerCircularStaticPool.f_SINGLETON := GenericTrackingLayerCircularStaticPool().jinit_GenericTrackingLayerCircularStaticPool_0()
    }

    initFields_GenericTrackingLayerCircularStaticPool() {
    }
    jinit_GenericTrackingLayerCircularStaticPool_0() {
        this.jinit_AllBinaryLayerCircularPool_0()
        this.initFields_GenericTrackingLayerCircularStaticPool()
        return this
    }
    static getInstance_0() {
        return GenericTrackingLayerCircularStaticPool.f_SINGLETON
    }
}


