; Generated Code Do Not Modify
; package org.allbinary.game.layer.special

class Special3GameInputProcessor extends SpecialGameInputProcessor {

    initFields_Special3GameInputProcessor() {
    }
    jinit_Special3GameInputProcessor_1(l_collidableDestroyableDamageableLayer) {
        this.jinit_SpecialGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
        this.initFields_Special3GameInputProcessor()
        return this
    }
    processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) {
        this.f_collidableDestroyableDamageableLayer.special3_2(l_allbinaryLayerManager, l_gameKeyEvent)
    }
}


