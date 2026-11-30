; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.weapon.mine

class MineCountedPickedUpLayerInterfaceFactory extends CountedPickedUpLayerInterfaceFactory {
    f_weaponLayerCircularStaticPool := JNull
    f_weaponProperties := JNull
    f_smallIntegerSingletonFactory := JNull
    static f_pickedUpLayerInterfaceFactoryInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "MineCountedPickedUpLayerInterfaceFactory")
            return
        MineCountedPickedUpLayerInterfaceFactory.f_pickedUpLayerInterfaceFactoryInterface := CountedPickedUpLayerInterfaceFactory.f_NULL_COUNTED_PICKUP_LAYER_FACTORY
    }

    initFields_MineCountedPickedUpLayerInterfaceFactory() {
        this.f_weaponLayerCircularStaticPool := MineLayerCircularStaticPool.getInstance_0()
        this.f_weaponProperties := WeaponProperties().jinit_WeaponProperties_5((-(1)), (-(1)), 0, 8000, JR.i16(10))
        this.f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory.getInstance_0()
    }
    static init_0() {
        MineCountedPickedUpLayerInterfaceFactory.f_pickedUpLayerInterfaceFactoryInterface := MineCountedPickedUpLayerInterfaceFactory().jinit_MineCountedPickedUpLayerInterfaceFactory_0()
    }
    jinit_MineCountedPickedUpLayerInterfaceFactory_0() {
        this.jinit_CountedPickedUpLayerInterfaceFactory_3(PickedUpLayerTypeFactory.getInstance_0().f_MINE, IconLayerFactory.getInstance_3(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(MineWeaponResources.getInstance_0().f_DROP_ICON_RESOURCE).getInstance_1(0), 10, 10), FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(MineWeaponResources.getInstance_0().f_DROP_RESOURCE).getInstance_1(0))
        this.initFields_MineCountedPickedUpLayerInterfaceFactory()
        return this
    }
    static getInstance_0() {
        return MineCountedPickedUpLayerInterfaceFactory.f_pickedUpLayerInterfaceFactoryInterface
    }
    getTotal_0() {
        return 3
    }
    getNextInstance_4(l_hashtable, l_x, l_y, l_z) {
        l_sourceLayerInterface := l_hashtable.get_1(this.f_smallIntegerSingletonFactory.getAt_1(0))
        l_angle := l_hashtable.get_1(this.f_smallIntegerSingletonFactory.getAt_1(1))
        l_scoreableInterface := l_sourceLayerInterface
        return this.f_weaponLayerCircularStaticPool.getInstanceWeaponLayer_8(l_sourceLayerInterface, l_x, l_y, l_z, l_angle.intValue_0(), 0, this.f_weaponProperties, l_scoreableInterface)
    }
}


