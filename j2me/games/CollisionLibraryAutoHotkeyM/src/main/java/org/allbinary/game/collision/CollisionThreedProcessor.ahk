; Generated Code Do Not Modify
; package org.allbinary.game.collision

class CollisionThreedProcessor extends CollisionProcessor {

    initFields_CollisionThreedProcessor() {
    }

    jinit_CollisionThreedProcessor_0() {
        this.jinit_CollisionProcessor_0()
        this.initFields_CollisionThreedProcessor()
        return this
    }
    isCollision_2(l_myLayer, l_myLayer2) {
        if (((((((l_myLayer2.getXP_0() >= l_myLayer.getX2_0()) || (l_myLayer2.getYP_0() >= l_myLayer.getY2_0())) || (l_myLayer2.getX2_0() <= l_myLayer.getXP_0())) || (l_myLayer2.getY2_0() <= l_myLayer.getYP_0())) || (l_myLayer2.getZP_0() < l_myLayer.getZ2_0())) || (l_myLayer2.getZ2_0() > l_myLayer.getZP_0()))) {
            return false
        } else {
            return true
        }
    }
}


