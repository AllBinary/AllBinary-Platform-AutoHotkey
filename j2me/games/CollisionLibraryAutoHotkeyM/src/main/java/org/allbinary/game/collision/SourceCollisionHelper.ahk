; Generated Code Do Not Modify
; package org.allbinary.game.collision

class SourceCollisionHelper extends CollisionHelper {

    initFields_SourceCollisionHelper() {
    }
    jinit_SourceCollisionHelper_1(l_layerInterface) {
        this.jinit_CollisionHelper_1(l_layerInterface)
        this.initFields_SourceCollisionHelper()
        return this
    }
    isCollidable_1(l_layerInterface) {
        if ((!JR.eq(this.f_sourceLayerInterface, l_layerInterface))) {
            return true
        }
        return false
    }
}


