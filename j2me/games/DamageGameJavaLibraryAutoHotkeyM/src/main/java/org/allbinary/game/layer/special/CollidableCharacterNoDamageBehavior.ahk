; Generated Code Do Not Modify
; package org.allbinary.game.layer.special

class CollidableCharacterNoDamageBehavior extends CollidableDestroyableDamageableBehavior {

    initFields_CollidableCharacterNoDamageBehavior() {
    }
    jinit_CollidableCharacterNoDamageBehavior_1(l_collidable) {
        this.jinit_CollidableDestroyableDamageableBehavior_1(l_collidable)
        this.initFields_CollidableCharacterNoDamageBehavior()
        return this
    }
    collide_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) {
        l_collisionTypeFactory := CollisionTypeFactory.getInstance_0()
        l_collisionType := l_collidableInterfaceCompositeInterface.getCollidableInferface_0().getCollisionTypeWith_1(l_ownerLayer)
        if ((JR.eq(l_collisionType, l_collisionTypeFactory.f_PICKUP))) {
            l_collidableDestroyableDamageableLayer := l_ownerLayer
            l_collidableDestroyableDamageableLayer.getPickupBehavior_0().doPickupLayer_1(l_collidableInterfaceCompositeInterface)
        } else {
        }
    }
    collideInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) {
        ForcedLogUtil.log_2(this.f_commonStrings.f_NOT_IMPLEMENTED, this)
    }
}


