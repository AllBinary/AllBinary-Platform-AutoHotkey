; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.weapon.mine

class MineLayerFactory extends JObject {
    static jinterfaces := " AllBinaryLayerFactoryInterface "
    f_viewPositionFactoryInterface := JNull

    initFields_MineLayerFactory() {
    }
    jinit_MineLayerFactory_1(l_viewPositionFactoryInterface) {
        this.jinit_JObject_0()
        this.initFields_MineLayerFactory()
        this.f_viewPositionFactoryInterface := l_viewPositionFactoryInterface
        return this
    }
    getInstance_0() {
        return MineLayer().jinit_MineLayer_1(this.f_viewPositionFactoryInterface.getInstance_0())
    }
}


