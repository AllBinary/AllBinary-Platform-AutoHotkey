; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.pickup

class FallingPickupLayer extends PickupLayer {
    static jinterfaces := " TickableInterface "
    static f_NAME := "FallingPickupLayer"

    initFields_FallingPickupLayer() {
    }
    jinit_FallingPickupLayer_1(l_remoteInfo) {
        this.jinit_PickupLayer_7(FallingPickupLayer.f_NAME, l_remoteInfo, 0, CountedPickedUpLayerInterfaceFactory.f_NULL_COUNTED_PICKUP_LAYER_FACTORY, NullAnimationFactory.getFactoryInstance_0().getInstance_1(0), Rectangle().jinit_Rectangle_3(PointFactory.getInstance_0().f_ZERO_ZERO, 0, 0), ViewPosition.getInstanceD_0())
        this.initFields_FallingPickupLayer()
        return this
    }
    processTick_1(l_allBinaryLayerManager) {
        this.setPosition_3(this.f_x, (this.f_y + 1), this.f_z)
    }
    implmentsTickableInterface_0() {
        return true
    }
}


