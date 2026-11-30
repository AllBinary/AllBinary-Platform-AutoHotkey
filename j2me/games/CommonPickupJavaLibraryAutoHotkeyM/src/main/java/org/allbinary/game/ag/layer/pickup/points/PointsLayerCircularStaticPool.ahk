; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.pickup.points

class PointsLayerCircularStaticPool extends AllBinaryLayerCircularPool {

    initFields_PointsLayerCircularStaticPool() {
    }
    jinit_PointsLayerCircularStaticPool_2(l_allbinaryLayerFactoryInterface, l_total) {
        this.jinit_AllBinaryLayerCircularPool_0()
        this.initFields_PointsLayerCircularStaticPool()
        super.initAllBinaryLayerCircularPool_2(l_allbinaryLayerFactoryInterface, l_total)
        return this
    }
    visit_1(l_sourceLayerInterface) {
        l_pointsLayer := this.getNextInstance_0()
        l_scoreableInterface := l_sourceLayerInterface
        l_pointsLayer.visit_1(l_scoreableInterface)
    }
}


