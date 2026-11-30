; Generated Code Do Not Modify
; package org.allbinary.game.layer.special

class SpecialLeftGameInputProcessor extends SpecialGameInputProcessor {

    initFields_SpecialLeftGameInputProcessor() {
    }
    jinit_SpecialLeftGameInputProcessor_1(l_collidableDestroyableDamageableLayer) {
        this.jinit_SpecialGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
        this.initFields_SpecialLeftGameInputProcessor()
        return this
    }
    processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) {
        this.f_collidableDestroyableDamageableLayer.left_0()
    }
}


