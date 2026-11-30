; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.pickup.life

class LifeLayerCircularStaticPool extends AllBinaryLayerCircularPool {

    initFields_LifeLayerCircularStaticPool() {
    }
    jinit_LifeLayerCircularStaticPool_2(l_allbinaryLayerFactoryInterface, l_total) {
        this.jinit_AllBinaryLayerCircularPool_0()
        this.initFields_LifeLayerCircularStaticPool()
        super.initAllBinaryLayerCircularPool_2(l_allbinaryLayerFactoryInterface, l_total)
        return this
    }
    visit_1(l_sourceLayerInterface) {
        l_lifeLayer := this.getNextInstance_0()
        l_lifeInterfaceCompositeInterface := l_sourceLayerInterface
        l_lifeInterface := l_lifeInterfaceCompositeInterface.getLifeInterface_0()
        l_lifeLayer.visit_1(l_lifeInterface)
    }
}


