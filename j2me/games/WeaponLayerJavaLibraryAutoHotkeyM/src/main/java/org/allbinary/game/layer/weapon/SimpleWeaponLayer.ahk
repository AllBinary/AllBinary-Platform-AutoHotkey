; Generated Code Do Not Modify
; package org.allbinary.game.layer.weapon

class SimpleWeaponLayer extends WeaponLayer {

    initFields_SimpleWeaponLayer() {
    }
    static createDestroyed_0() {
        return FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().getProcedural_1(ExplosionResources.getInstance_0().f_THIRD_EXPLOSION_RESOURCE).getInstanceAnimation_1(NullIndexedAnimationFactory.getFactoryInstance_0().getInstance_1(0))
    }
    jinit_SimpleWeaponLayer_8(l_name, l_remoteInfo, l_multiPlayerType, l_movement, l_animationInterface, l_destroyedAnimationInterface, l_rectangle, l_viewPosition) {
        this.jinit_WeaponLayer_8(l_name, l_remoteInfo, l_multiPlayerType, l_movement, l_animationInterface, l_destroyedAnimationInterface, l_rectangle, l_viewPosition)
        this.initFields_SimpleWeaponLayer()
        this.setCollidableInferface_1(CollidableWeaponBehavior().jinit_CollidableWeaponBehavior_1(true))
        return this
    }
}


