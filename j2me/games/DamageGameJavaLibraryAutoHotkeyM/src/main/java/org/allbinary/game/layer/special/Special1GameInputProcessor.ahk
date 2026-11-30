; Generated Code Do Not Modify
; package org.allbinary.game.layer.special

class Special1GameInputProcessor extends SpecialGameInputProcessor {

    initFields_Special1GameInputProcessor() {
    }
    jinit_Special1GameInputProcessor_1(l_collidableDestroyableDamageableLayer) {
        this.jinit_SpecialGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
        this.initFields_Special1GameInputProcessor()
        return this
    }
    processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) {
        this.f_collidableDestroyableDamageableLayer.special1_2(l_allbinaryLayerManager, l_gameKeyEvent)
    }
}


