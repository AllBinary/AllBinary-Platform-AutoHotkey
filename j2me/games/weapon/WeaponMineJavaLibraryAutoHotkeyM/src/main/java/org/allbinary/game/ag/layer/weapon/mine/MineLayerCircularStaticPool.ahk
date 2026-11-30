; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.weapon.mine

class MineLayerCircularStaticPool extends JObject {
    static f_WEAPON_LAYER_CIRCULAR_STATIC_POOL := JNull

    static __New() {
        if (this.Prototype.__Class != "MineLayerCircularStaticPool")
            return
        MineLayerCircularStaticPool.f_WEAPON_LAYER_CIRCULAR_STATIC_POOL := WeaponLayerCircularPool().jinit_WeaponLayerCircularPool_0()
    }

    initFields_MineLayerCircularStaticPool() {
    }

    jinit_MineLayerCircularStaticPool_0() {
        this.jinit_JObject_0()
        this.initFields_MineLayerCircularStaticPool()
        return this
    }
    static init_1(l_viewPositionFactoryInterface) {
        MineCountedPickedUpLayerInterfaceFactory.init_0()
        MineLayerCircularStaticPool.f_WEAPON_LAYER_CIRCULAR_STATIC_POOL.initAllBinaryLayerCircularPool_2(MineLayerFactory().jinit_MineLayerFactory_1(l_viewPositionFactoryInterface), 20)
    }
    static getInstance_0() {
        return MineLayerCircularStaticPool.f_WEAPON_LAYER_CIRCULAR_STATIC_POOL
    }
}


