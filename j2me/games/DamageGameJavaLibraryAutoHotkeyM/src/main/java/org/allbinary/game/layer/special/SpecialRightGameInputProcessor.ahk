; Generated Code Do Not Modify
; package org.allbinary.game.layer.special

class SpecialRightGameInputProcessor extends SpecialGameInputProcessor {

    initFields_SpecialRightGameInputProcessor() {
    }
    jinit_SpecialRightGameInputProcessor_1(l_collidableDestroyableDamageableLayer) {
        this.jinit_SpecialGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
        this.initFields_SpecialRightGameInputProcessor()
        return this
    }
    processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) {
        this.f_collidableDestroyableDamageableLayer.right_0()
    }
}


