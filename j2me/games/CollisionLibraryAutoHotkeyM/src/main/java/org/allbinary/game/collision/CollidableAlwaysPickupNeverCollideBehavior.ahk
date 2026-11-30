; Generated Code Do Not Modify
; package org.allbinary.game.collision

class CollidableAlwaysPickupNeverCollideBehavior extends CollidableNeverCollideBehavior {

    initFields_CollidableAlwaysPickupNeverCollideBehavior() {
    }
    jinit_CollidableAlwaysPickupNeverCollideBehavior_0() {
        this.jinit_CollidableNeverCollideBehavior_1(true)
        this.initFields_CollidableAlwaysPickupNeverCollideBehavior()
        return this
    }
    getCollisionTypeWith_1(l_layerInterface) {
        return CollisionTypeFactory.getInstance_0().f_PICKUP
    }
}


