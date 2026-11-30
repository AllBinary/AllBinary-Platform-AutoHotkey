; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.pickup.health

class HealLayerCircularStaticPool extends AllBinaryLayerCircularPool {

    initFields_HealLayerCircularStaticPool() {
    }
    jinit_HealLayerCircularStaticPool_2(l_allbinaryLayerFactoryInterface, l_total) {
        this.jinit_AllBinaryLayerCircularPool_0()
        this.initFields_HealLayerCircularStaticPool()
        super.initAllBinaryLayerCircularPool_2(l_allbinaryLayerFactoryInterface, l_total)
        return this
    }
    visit_1(l_sourceLayerInterface) {
        l_healLayer := this.getNextInstance_0()
        l_healthInterfaceCompositeInterface := l_sourceLayerInterface
        l_healthInterface := l_healthInterfaceCompositeInterface.getHealthInterface_0()
        l_healLayer.visit_1(l_healthInterface)
    }
}


