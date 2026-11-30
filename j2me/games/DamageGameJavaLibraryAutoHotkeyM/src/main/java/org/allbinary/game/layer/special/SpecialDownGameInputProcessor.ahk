; Generated Code Do Not Modify
; package org.allbinary.game.layer.special

class SpecialDownGameInputProcessor extends SpecialGameInputProcessor {

    initFields_SpecialDownGameInputProcessor() {
    }
    jinit_SpecialDownGameInputProcessor_1(l_collidableDestroyableDamageableLayer) {
        this.jinit_SpecialGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
        this.initFields_SpecialDownGameInputProcessor()
        return this
    }
    processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) {
        this.f_collidableDestroyableDamageableLayer.down_0()
    }
}


