; Generated Code Do Not Modify
; package org.allbinary.game.collision

class CollidableInterface extends JObject {
    static jinterfaces := " NamedInterface "

    jinit_CollidableInterface_0() {
        return this
    }
    isCollidable_1(l_ownerLayer) {
        throw JR.abstractMethod("isCollidable")
    }
    isCollision_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) {
        throw JR.abstractMethod("isCollision")
    }
    collide_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) {
        throw JR.abstractMethod("collide")
    }
    getCollisionTypeWith_1(l_layerInterface) {
        throw JR.abstractMethod("getCollisionTypeWith")
    }
}


