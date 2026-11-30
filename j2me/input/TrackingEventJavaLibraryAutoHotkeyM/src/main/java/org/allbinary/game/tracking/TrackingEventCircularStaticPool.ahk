; Generated Code Do Not Modify
; package org.allbinary.game.tracking

class TrackingEventCircularStaticPool extends JObject {
    f_EVENT_POOL := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TrackingEventCircularStaticPool")
            return
        TrackingEventCircularStaticPool.f_instance := TrackingEventCircularStaticPool().jinit_TrackingEventCircularStaticPool_0()
    }

    initFields_TrackingEventCircularStaticPool() {
        this.f_EVENT_POOL := AllBinaryEventCircularPool().jinit_AllBinaryEventCircularPool_1(20)
    }

    jinit_TrackingEventCircularStaticPool_0() {
        this.jinit_JObject_0()
        this.initFields_TrackingEventCircularStaticPool()
        return this
    }
    static getInstance_0() {
        return TrackingEventCircularStaticPool.f_instance
    }
    init_0() {
        this.f_EVENT_POOL.initAllBinaryEventCircularPool_1(TrackingEventFactory().jinit_TrackingEventFactory_0())
    }
    getNextInstance_1(l_layerInterface) {
        l_trackingEvent := this.f_EVENT_POOL.getNextInstance_0()
        l_trackingEvent.setLayerInterfaceForCircularStaticPool_1(l_layerInterface)
        return l_trackingEvent
    }
}


