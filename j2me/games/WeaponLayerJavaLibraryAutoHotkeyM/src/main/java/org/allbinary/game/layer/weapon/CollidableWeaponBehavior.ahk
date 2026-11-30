; Generated Code Do Not Modify
; package org.allbinary.game.layer.weapon

class CollidableWeaponBehavior extends CollidableDestroyableDamageableBehavior {
    f_collided := false
    f_collisionHelper := JNull
    static f_NULL_COLLIDABLE_WEAPON_BEHAVIOR := JNull

    static __New() {
        if (this.Prototype.__Class != "CollidableWeaponBehavior")
            return
        CollidableWeaponBehavior.f_NULL_COLLIDABLE_WEAPON_BEHAVIOR := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_CollidableWeaponBehavior() {
    }
    static getNullInstance_0() {
        if ((JR.eq(CollidableWeaponBehavior.f_NULL_COLLIDABLE_WEAPON_BEHAVIOR, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            CollidableWeaponBehavior.f_NULL_COLLIDABLE_WEAPON_BEHAVIOR := CollidableWeaponBehavior().jinit_CollidableWeaponBehavior_1(false)
        }
        return CollidableWeaponBehavior.f_NULL_COLLIDABLE_WEAPON_BEHAVIOR
    }
    jinit_CollidableWeaponBehavior_1(l_collidable) {
        this.jinit_CollidableDestroyableDamageableBehavior_1(l_collidable)
        this.initFields_CollidableWeaponBehavior()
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
        l_ownerDamageableInterface := l_ownerLayer
        l_damageableInterface := l_collidableInterfaceCompositeInterface
        this.f_damageUtil.process_2(l_ownerDamageableInterface, l_damageableInterface)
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


