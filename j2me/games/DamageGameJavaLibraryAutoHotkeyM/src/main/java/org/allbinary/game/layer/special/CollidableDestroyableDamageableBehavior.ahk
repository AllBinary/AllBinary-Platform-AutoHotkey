; Generated Code Do Not Modify
; package org.allbinary.game.layer.special

class CollidableDestroyableDamageableBehavior extends CollidableBaseBehavior {
    f_damageUtil := JNull

    initFields_CollidableDestroyableDamageableBehavior() {
        this.f_damageUtil := DamageUtil.getInstance_0()
    }
    jinit_CollidableDestroyableDamageableBehavior_1(l_collidable) {
        this.jinit_CollidableBaseBehavior_1(l_collidable)
        this.initFields_CollidableDestroyableDamageableBehavior()
        return this
    }
    isCollision_2(l_ownerLayer, l_collisionLayer) {
        if ((!JR.eq(l_ownerLayer.getGroupInterface_0()[1], l_collisionLayer.getGroupInterface_0()[1]))) {
            return super.isCollision_2(l_ownerLayer, l_collisionLayer)
        }
        return false
    }
    collide_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) {
        l_ownerCollidableDestroyableDamageableLayer := l_ownerLayer
        l_collidableDestroyableDamageableLayer := l_collidableInterfaceCompositeInterface
        l_ownerCollidableDestroyableDamageableLayer.damage_2(l_collidableDestroyableDamageableLayer.getDamage_1(0), 0)
    }
    isCollisionInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) {
        ForcedLogUtil.log_2("No Longer Used", this)
        return false
    }
    collideInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) {
        ForcedLogUtil.log_2("No Longer Used", this)
    }
}


