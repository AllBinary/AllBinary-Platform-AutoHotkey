; Generated Code Do Not Modify
; package org.allbinary.game.layer.special

class SpecialFireGameInputProcessor extends SpecialGameInputProcessor {

    initFields_SpecialFireGameInputProcessor() {
    }
    jinit_SpecialFireGameInputProcessor_1(l_collidableDestroyableDamageableLayer) {
        this.jinit_SpecialGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
        this.initFields_SpecialFireGameInputProcessor()
        return this
    }
    processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) {
        this.f_collidableDestroyableDamageableLayer.fire_2(l_allbinaryLayerManager, l_gameKeyEvent)
    }
}


