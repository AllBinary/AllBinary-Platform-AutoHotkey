; Generated Code Do Not Modify
; package org.allbinary.game.combat.destroy

class DestroyableSimpleBehavior extends DestroyableBaseBehavior {
    f_ownerLayer := JNull
    f_destroyed := false

    initFields_DestroyableSimpleBehavior() {
        this.f_destroyed := false
    }
    jinit_DestroyableSimpleBehavior_1(l_ownerLayer) {
        this.jinit_DestroyableBaseBehavior_0()
        this.initFields_DestroyableSimpleBehavior()
        this.f_ownerLayer := l_ownerLayer
        return this
    }
    isDestroyed_0() {
        return this.f_destroyed
    }
    setDestroyed_1(l_destroyed) {
        this.f_destroyed := l_destroyed
        if (this.isDestroyed_0()) {
            DestroyedLayerProcessor.getInstance_0().add_1(this.f_ownerLayer)
        }
    }
}


