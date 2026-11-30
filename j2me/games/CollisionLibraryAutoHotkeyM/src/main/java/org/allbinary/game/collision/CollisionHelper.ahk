; Generated Code Do Not Modify
; package org.allbinary.game.collision

class CollisionHelper extends JObject {
    f_sourceLayerInterface := JNull

    initFields_CollisionHelper() {
    }
    jinit_CollisionHelper_1(l_sourceLayerInterface) {
        this.jinit_JObject_0()
        this.initFields_CollisionHelper()
        this.f_sourceLayerInterface := l_sourceLayerInterface
        return this
    }
    isCollidable_1(l_layerInterface) {
        return true
    }
    getOwnerLayerInterface_0() {
        return this.f_sourceLayerInterface
    }
    setOwnerLayerInterface_1(l_sourceLayerInterface) {
        this.f_sourceLayerInterface := l_sourceLayerInterface
    }
}


