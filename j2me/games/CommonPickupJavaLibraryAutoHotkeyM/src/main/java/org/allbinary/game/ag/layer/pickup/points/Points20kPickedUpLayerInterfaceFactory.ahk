; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.pickup.points

class Points20kPickedUpLayerInterfaceFactory extends PickedUpLayerInterfaceFactory {
    static jinterfaces := " PickupProcessorInterface "
    f_pool := JNull
    static f_pickedUpLayerInterfaceFactoryInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "Points20kPickedUpLayerInterfaceFactory")
            return
        Points20kPickedUpLayerInterfaceFactory.f_pickedUpLayerInterfaceFactoryInterface := CountedPickedUpLayerInterfaceFactory.f_NULL_COUNTED_PICKUP_LAYER_FACTORY
    }

    initFields_Points20kPickedUpLayerInterfaceFactory() {
        this.f_pool := PointsLayerCircularStaticPool().jinit_PointsLayerCircularStaticPool_2(PointsLayerFactory().jinit_PointsLayerFactory_1(JR.i32(GameConfigurationUtil.getInstance_0().getCompetitionValue_0() * 20000)), 1)
    }
    static init_0() {
        Points20kPickedUpLayerInterfaceFactory.f_pickedUpLayerInterfaceFactoryInterface := Points20kPickedUpLayerInterfaceFactory().jinit_Points20kPickedUpLayerInterfaceFactory_0()
    }
    jinit_Points20kPickedUpLayerInterfaceFactory_0() {
        this.jinit_PickedUpLayerInterfaceFactory_3(PickedUpLayerTypeFactory.getInstance_0().f_POINTS, IconLayerFactory.getInstance_3(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(PointsResources.getInstance_0().f_RESOURCE_2).getInstance_1(0), 10, 10), FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(PointsResources.getInstance_0().f_RESOURCE_2).getInstance_1(0))
        this.initFields_Points20kPickedUpLayerInterfaceFactory()
        return this
    }
    getTotal_0() {
        return 1
    }
    static getInstance_0() {
        return Points20kPickedUpLayerInterfaceFactory.f_pickedUpLayerInterfaceFactoryInterface
    }
    process_1(l_sourceLayerInterface) {
        this.f_pool.visit_1(l_sourceLayerInterface)
    }
}


