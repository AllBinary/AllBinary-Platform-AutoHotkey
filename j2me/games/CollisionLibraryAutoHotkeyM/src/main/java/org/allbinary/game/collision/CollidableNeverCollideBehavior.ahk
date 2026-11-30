; Generated Code Do Not Modify
; package org.allbinary.game.collision

class CollidableNeverCollideBehavior extends CollidableBaseBehavior {

    initFields_CollidableNeverCollideBehavior() {
    }
    jinit_CollidableNeverCollideBehavior_1(l_isCollidable) {
        this.jinit_CollidableBaseBehavior_1(l_isCollidable)
        this.initFields_CollidableNeverCollideBehavior()
        return this
    }
    isCollision_2(l_ownerLayer, l_allbinaryCollidableLayer) {
        return false
    }
    collide_2(l_ownerLayer, l_allbinaryCollidableLayer) {
    }
    collideInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) {
    }
    isCollisionInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) {
        return false
    }
}


