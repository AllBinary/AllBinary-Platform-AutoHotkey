; Generated Code Do Not Modify
; package org.allbinary.game.collision

class Collision2DProcessor extends CollisionProcessor {

    initFields_Collision2DProcessor() {
    }

    jinit_Collision2DProcessor_0() {
        this.jinit_CollisionProcessor_0()
        this.initFields_Collision2DProcessor()
        return this
    }
    isCollision_2(l_myLayer, l_myLayer2) {
        if (((((l_myLayer2.getXP_0() >= l_myLayer.getX2_0()) || (l_myLayer2.getYP_0() >= l_myLayer.getY2_0())) || (l_myLayer2.getX2_0() <= l_myLayer.getXP_0())) || (l_myLayer2.getY2_0() <= l_myLayer.getYP_0()))) {
            return false
        } else {
            return true
        }
    }
}


