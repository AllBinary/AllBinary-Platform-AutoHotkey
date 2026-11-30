; Generated Code Do Not Modify
; package org.allbinary.game.layer.special

class SpecialStrafeLeftGameInputProcessor extends SpecialGameInputProcessor {

    initFields_SpecialStrafeLeftGameInputProcessor() {
    }
    jinit_SpecialStrafeLeftGameInputProcessor_1(l_collidableDestroyableDamageableLayer) {
        this.jinit_SpecialGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
        this.initFields_SpecialStrafeLeftGameInputProcessor()
        return this
    }
    processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) {
        this.f_collidableDestroyableDamageableLayer.strafeLeft_0()
    }
}


