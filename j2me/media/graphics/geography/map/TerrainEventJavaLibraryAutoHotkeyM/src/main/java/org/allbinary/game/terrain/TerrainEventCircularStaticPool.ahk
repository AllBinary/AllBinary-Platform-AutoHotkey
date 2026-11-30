; Generated Code Do Not Modify
; package org.allbinary.game.terrain

class TerrainEventCircularStaticPool extends JObject {
    f_EVENT_POOL := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TerrainEventCircularStaticPool")
            return
        TerrainEventCircularStaticPool.f_instance := TerrainEventCircularStaticPool().jinit_TerrainEventCircularStaticPool_0()
    }

    initFields_TerrainEventCircularStaticPool() {
        this.f_EVENT_POOL := AllBinaryEventCircularPool().jinit_AllBinaryEventCircularPool_1(20)
    }

    jinit_TerrainEventCircularStaticPool_0() {
        this.jinit_JObject_0()
        this.initFields_TerrainEventCircularStaticPool()
        return this
    }
    static getInstance_0() {
        return TerrainEventCircularStaticPool.f_instance
    }
    init_0() {
        this.f_EVENT_POOL.initAllBinaryEventCircularPool_1(TerrainEventFactory().jinit_TerrainEventFactory_0())
    }
    getNext_1(l_basicTerrainInfo) {
        l_trackingEvent := this.f_EVENT_POOL.getNextInstance_0()
        l_trackingEvent.setBasicTerrainInfoForCircularStaticPool_1(l_basicTerrainInfo)
        return l_trackingEvent
    }
}


