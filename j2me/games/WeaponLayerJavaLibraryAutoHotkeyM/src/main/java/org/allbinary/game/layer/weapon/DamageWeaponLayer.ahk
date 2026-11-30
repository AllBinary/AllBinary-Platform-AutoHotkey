; Generated Code Do Not Modify
; package org.allbinary.game.layer.weapon

class DamageWeaponLayer extends WeaponLayer {

    initFields_DamageWeaponLayer() {
    }
    jinit_DamageWeaponLayer_11(l_name, l_remoteInfo, l_movement, l_animationInterface, l_destroyedAnimationInterface, l_rectangle, l_viewPosition, l_username, l_actorSessionId, l_id, l_multiPlayerType) {
        this.jinit_WeaponLayer_8(l_name, l_remoteInfo, l_multiPlayerType, l_movement, l_animationInterface, l_destroyedAnimationInterface, l_rectangle, l_viewPosition)
        this.initFields_DamageWeaponLayer()
        this.setCollidableInferface_1(CollidableDamageWeaponBehavior().jinit_CollidableDamageWeaponBehavior_1(true))
        return this
    }
}


