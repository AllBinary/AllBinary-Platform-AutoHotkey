; Generated Code Do Not Modify
; package org.allbinary.game.layer.pickup

class PickupLayerCircularStaticPool extends AllBinaryLayerCircularPool {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "PickupLayerCircularStaticPool")
            return
        PickupLayerCircularStaticPool.f_SINGLETON := PickupLayerCircularStaticPool().jinit_PickupLayerCircularStaticPool_0()
    }

    initFields_PickupLayerCircularStaticPool() {
    }
    jinit_PickupLayerCircularStaticPool_0() {
        this.jinit_AllBinaryLayerCircularPool_0()
        this.initFields_PickupLayerCircularStaticPool()
        return this
    }
    static getInstance_0() {
        return PickupLayerCircularStaticPool.f_SINGLETON
    }
    getInstanceXYZ_4(l_pickedUpLayerInterfaceFactoryInterface, l_x, l_y, l_z) {
        l_pickupLayer := this.getNextInstance_0()
        l_pickupLayer.initXYZ_3(l_x, l_y, l_z)
        l_pickupLayer.init_2(l_pickedUpLayerInterfaceFactoryInterface, l_pickedUpLayerInterfaceFactoryInterface.getAnimationInterface_0())
        return l_pickupLayer
    }
}


