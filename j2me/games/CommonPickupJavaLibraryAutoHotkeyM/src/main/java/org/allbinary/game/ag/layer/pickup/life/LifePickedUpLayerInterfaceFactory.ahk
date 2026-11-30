; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.pickup.life

class LifePickedUpLayerInterfaceFactory extends PickedUpLayerInterfaceFactory {
    static jinterfaces := " PickupProcessorInterface "
    f_pool := JNull
    static f_pickedUpLayerInterfaceFactoryInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "LifePickedUpLayerInterfaceFactory")
            return
        LifePickedUpLayerInterfaceFactory.f_pickedUpLayerInterfaceFactoryInterface := CountedPickedUpLayerInterfaceFactory.f_NULL_COUNTED_PICKUP_LAYER_FACTORY
    }

    initFields_LifePickedUpLayerInterfaceFactory() {
        this.f_pool := LifeLayerCircularStaticPool().jinit_LifeLayerCircularStaticPool_2(LifeLayerFactory().jinit_LifeLayerFactory_0(), 1)
    }
    static init_0() {
        LifePickedUpLayerInterfaceFactory.f_pickedUpLayerInterfaceFactoryInterface := LifePickedUpLayerInterfaceFactory().jinit_LifePickedUpLayerInterfaceFactory_0()
    }
    jinit_LifePickedUpLayerInterfaceFactory_0() {
        this.jinit_PickedUpLayerInterfaceFactory_3(PickedUpLayerTypeFactory.getInstance_0().f_LIFE, IconLayerFactory.getInstance_3(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(LifeResources.getInstance_0().f_RESOURCE).getInstance_1(0), 10, 10), FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(LifeResources.getInstance_0().f_RESOURCE).getInstance_1(0))
        this.initFields_LifePickedUpLayerInterfaceFactory()
        return this
    }
    getTotal_0() {
        return 1
    }
    static getInstance_0() {
        return LifePickedUpLayerInterfaceFactory.f_pickedUpLayerInterfaceFactoryInterface
    }
    process_1(l_sourceLayerInterface) {
        this.f_pool.visit_1(l_sourceLayerInterface)
    }
}


