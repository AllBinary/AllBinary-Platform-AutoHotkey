; Generated Code Do Not Modify
; package org.allbinary.game.layer.special

class SpecialUpGameInputProcessor extends SpecialGameInputProcessor {

    initFields_SpecialUpGameInputProcessor() {
    }
    jinit_SpecialUpGameInputProcessor_1(l_collidableDestroyableDamageableLayer) {
        this.jinit_SpecialGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
        this.initFields_SpecialUpGameInputProcessor()
        return this
    }
    processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) {
        this.f_collidableDestroyableDamageableLayer.up_0()
    }
}


