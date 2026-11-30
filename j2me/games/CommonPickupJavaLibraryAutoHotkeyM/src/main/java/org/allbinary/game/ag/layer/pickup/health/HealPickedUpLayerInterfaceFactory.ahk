; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.pickup.health

class HealPickedUpLayerInterfaceFactory extends PickedUpLayerInterfaceFactory {
    static jinterfaces := " PickupProcessorInterface "
    f_pool := JNull
    static f_pickedUpLayerInterfaceFactoryInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "HealPickedUpLayerInterfaceFactory")
            return
        HealPickedUpLayerInterfaceFactory.f_pickedUpLayerInterfaceFactoryInterface := CountedPickedUpLayerInterfaceFactory.f_NULL_COUNTED_PICKUP_LAYER_FACTORY
    }

    initFields_HealPickedUpLayerInterfaceFactory() {
        this.f_pool := HealLayerCircularStaticPool().jinit_HealLayerCircularStaticPool_2(HealLayerFactory().jinit_HealLayerFactory_0(), 1)
    }
    static init_0() {
        HealPickedUpLayerInterfaceFactory.f_pickedUpLayerInterfaceFactoryInterface := HealPickedUpLayerInterfaceFactory().jinit_HealPickedUpLayerInterfaceFactory_0()
    }
    jinit_HealPickedUpLayerInterfaceFactory_0() {
        this.jinit_PickedUpLayerInterfaceFactory_3(PickedUpLayerTypeFactory.getInstance_0().f_HEAL, IconLayerFactory.getInstance_3(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(HealthResources.getInstance_0().f_RESOURCE).getInstance_1(0), 10, 10), FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(HealthResources.getInstance_0().f_RESOURCE).getInstance_1(0))
        this.initFields_HealPickedUpLayerInterfaceFactory()
        return this
    }
    getTotal_0() {
        return 1
    }
    static getInstance_0() {
        return HealPickedUpLayerInterfaceFactory.f_pickedUpLayerInterfaceFactoryInterface
    }
    process_1(l_sourceLayerInterface) {
        this.f_pool.visit_1(l_sourceLayerInterface)
    }
}


