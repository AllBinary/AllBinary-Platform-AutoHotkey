; Generated Code Do Not Modify
; package org.allbinary.game.layer.weapon

class CollidableDamageWeaponBehavior extends CollidableDestroyableDamageableBehavior {
    f_collided := false
    f_collisionHelper := JNull

    initFields_CollidableDamageWeaponBehavior() {
    }
    jinit_CollidableDamageWeaponBehavior_1(l_collidable) {
        this.jinit_CollidableDestroyableDamageableBehavior_1(l_collidable)
        this.initFields_CollidableDamageWeaponBehavior()
        this.setCollided_1(false)
        this.setCollidable_1(true)
        this.f_collisionHelper := CollidableHelperFactory.getInstance_0()
        return this
    }
    init_1(l_sourceLayerInterface) {
        this.setCollided_1(false)
        this.f_collisionHelper.setOwnerLayerInterface_1(l_sourceLayerInterface)
    }
    isCollision_2(l_ownerLayer, l_collisionLayer) {
        if (this.f_collisionHelper.isCollidable_1(l_collisionLayer)) {
            if ((!JR.eq(l_ownerLayer.getGroupInterface_0()[1], l_collisionLayer.getGroupInterface_0()[1]))) {
                return super.isCollision_2(l_ownerLayer, l_collisionLayer)
            }
        }
        return false
    }
    collide_2(l_ownerLayer, l_collisionLayer) {
        super.collide_2(l_ownerLayer, l_collisionLayer)
        this.f_collided := true
    }
    isCollisionInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) {
        if (this.f_collisionHelper.isCollidable_1(l_collidableInterfaceCompositeInterface)) {
            l_layerInterface := l_collidableInterfaceCompositeInterface
            if ((!JR.eq(l_ownerLayer.getGroupInterface_0()[1], l_layerInterface.getGroupInterface_0()[1]))) {
                if (this.f_layerCollisionUtil.isCollision_2(l_ownerLayer, l_layerInterface)) {
                    return true
                }
            }
        }
        return false
    }
    collideInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) {
        this.f_damageUtil.process_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
        this.f_collided := true
    }
    getCollisionTypeWith_1(l_layerInterface) {
        return CollisionTypeFactory.getInstance_0().f_COLLISION
    }
    isCollided_0() {
        return this.f_collided
    }
    setCollided_1(l_collided) {
        this.f_collided := l_collided
    }
}


