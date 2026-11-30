; Generated Code Do Not Modify
; package org.allbinary.game.combat.destroy.event

class DestroyEventCircularStaticPool extends JObject {
    f_EVENT_POOL := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DestroyEventCircularStaticPool")
            return
        DestroyEventCircularStaticPool.f_instance := DestroyEventCircularStaticPool().jinit_DestroyEventCircularStaticPool_0()
    }

    initFields_DestroyEventCircularStaticPool() {
        this.f_EVENT_POOL := AllBinaryEventCircularPool().jinit_AllBinaryEventCircularPool_1(20)
    }
    static getInstance_0() {
        return DestroyEventCircularStaticPool.f_instance
    }
    jinit_DestroyEventCircularStaticPool_0() {
        this.jinit_JObject_0()
        this.initFields_DestroyEventCircularStaticPool()
        return this
    }
    init_1(l_combatGameCanvas) {
        this.f_EVENT_POOL.initAllBinaryEventCircularPool_1(DestroyEventFactory().jinit_DestroyEventFactory_1(l_combatGameCanvas))
    }
    getInstanceForLayer_1(l_layerInterface) {
        l_destroyedEvent := this.f_EVENT_POOL.getNextInstance_0()
        l_destroyedEvent.setLayerInterfaceForCircularStaticPool_1(l_layerInterface)
        return l_destroyedEvent
    }
}


