; Generated Code Do Not Modify
; package org.allbinary.game.layer.pickup

class PickupLayer extends MultiPlayerGameLayer {
    static jinterfaces := " PickedUpLayerInterface PickupableInterface "
    f_pickedUpLayerInterfaceFactoryInterface := JNull
    f_destroyed := false
    f_animationInterface := JNull

    initFields_PickupLayer() {
        this.f_pickedUpLayerInterfaceFactoryInterface := CountedPickedUpLayerInterfaceFactory.f_NULL_COUNTED_PICKUP_LAYER_FACTORY
        this.f_animationInterface := NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
    }
    jinit_PickupLayer_7(l_name, l_remoteInfo, l_total, l_pickedUpLayerInterfaceFactoryInterface, l_animationInterface, l_rectangle, l_viewPosition) {
        this.jinit_MultiPlayerGameLayer_5(l_remoteInfo, BasicGroupFactory.getInstance_0().f_NONE_ARRAY, l_name, l_rectangle, l_viewPosition)
        this.initFields_PickupLayer()
        this.setCollidableInferface_1(CollidableAlwaysPickupNeverCollideBehaviorFactory.getInstance_0().createBehavior_0())
        this.setLayerWidth_1(10)
        this.setLayerHeight_1(10)
        this.init_2(l_pickedUpLayerInterfaceFactoryInterface, l_animationInterface)
        return this
    }
    init_2(l_pickedUpLayerInterfaceFactoryInterface, l_animationInterface) {
        this.f_pickedUpLayerInterfaceFactoryInterface := l_pickedUpLayerInterfaceFactoryInterface
        this.f_animationInterface := l_animationInterface
        this.setDestroyed_1(false)
    }
    initXYZ_3(l_x, l_y, l_z) {
        this.setPosition_3(l_x, l_y, l_z)
    }
    paint_1(l_graphics) {
        l_viewPosition := this.getViewPosition_0()
        l_viewX := l_viewPosition.getX_0()
        l_viewY := l_viewPosition.getY_0()
        this.f_animationInterface.paintXY_3(l_graphics, l_viewX, l_viewY)
    }
    paintThreed_1(l_graphics) {
        l_viewPosition := this.getViewPosition_0()
        l_viewX := l_viewPosition.getX_0()
        l_viewY := l_viewPosition.getY_0()
        this.f_animationInterface.paintThreedXYZ_4(l_graphics, l_viewX, l_viewY, 3)
    }
    getPickedUpLayerInterfaceFactoryInterface_0() {
        return this.f_pickedUpLayerInterfaceFactoryInterface
    }
    setPickedUp_0() {
        this.setDestroyed_1(true)
    }
    isDestroyed_0() {
        return this.f_destroyed
    }
    setDestroyed_1(l_destroyed) {
        this.f_destroyed := l_destroyed
        if (this.isDestroyed_0()) {
            DestroyedLayerProcessor.getInstance_0().add_1(this)
        }
    }
    damage_2(l_damage, l_damageType) {
    }
    getDamage_1(l_damageType) {
        return 0
    }
    set_1_GL(l_gl) {
        l_openGLSurfaceChangedInterface := this.f_animationInterface
        l_openGLSurfaceChangedInterface.set_1(l_gl)
    }
    set_1_CombatProperties(a1) {
        return JR.superCall(MultiPlayerGameLayer, this, "set_1_CombatProperties", "set_1", a1)
    }
    set_1_CombatUpdatePlayer(a1) {
        return JR.superCall(MultiPlayerGameLayer, this, "set_1_CombatUpdatePlayer", "set_1", a1)
    }
    set_1(a1) {
        if (JR.isA(a1, "CombatProperties"))
            return this.set_1_CombatProperties(a1)
        if (JR.isA(a1, "CombatUpdatePlayer"))
            return this.set_1_CombatUpdatePlayer(a1)
        return this.set_1_GL(a1)
    }
}


