; Generated Code Do Not Modify
; package org.allbinary.game.layer

class CollidableRTSBehavior extends CollidableDestroyableDamageableBehavior {

    initFields_CollidableRTSBehavior() {
    }
    jinit_CollidableRTSBehavior_1(l_collidable) {
        this.jinit_CollidableDestroyableDamageableBehavior_1(l_collidable)
        this.initFields_CollidableRTSBehavior()
        return this
    }
    isCollision_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) {
        l_collisionTypeFactory := CollisionTypeFactory.getInstance_0()
        l_collisionType := l_collidableInterfaceCompositeInterface.getCollidableInferface_0().getCollisionTypeWith_1(l_ownerLayer)
        if ((JR.eq(l_collisionType, l_collisionTypeFactory.f_PICKUP))) {
        } else if ((JR.eq(l_collisionType, l_collisionTypeFactory.f_COLLISION))) {
            return super.isCollision_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
        } else {
            if (((((l_collidableInterfaceCompositeInterface.getX2_0() <= l_ownerLayer.getXP_0()) || (l_collidableInterfaceCompositeInterface.getY2_0() <= l_ownerLayer.getYP_0())) || (l_collidableInterfaceCompositeInterface.getYP_0() >= l_ownerLayer.getY2_0())) || (l_collidableInterfaceCompositeInterface.getXP_0() >= l_ownerLayer.getX2_0()))) {
                return false
            } else {
                return true
            }
        }
        return false
    }
    collide_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) {
        l_collisionTypeFactory := CollisionTypeFactory.getInstance_0()
        l_collisionType := l_collidableInterfaceCompositeInterface.getCollidableInferface_0().getCollisionTypeWith_1(l_ownerLayer)
        if ((JR.eq(l_collisionType, l_collisionTypeFactory.f_PICKUP))) {
        } else if ((JR.eq(l_collisionType, l_collisionTypeFactory.f_COLLISION))) {
            super.collide_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
        } else {
            this.collideNone_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
        }
    }
    collideNone_2(l_ownerLayer, l_collidableInterface) {
    }
}


