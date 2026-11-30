; Generated Code Do Not Modify
; package org.allbinary.game.layer.special

class Special2GameInputProcessor extends SpecialGameInputProcessor {

    initFields_Special2GameInputProcessor() {
    }
    jinit_Special2GameInputProcessor_1(l_collidableDestroyableDamageableLayer) {
        this.jinit_SpecialGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
        this.initFields_Special2GameInputProcessor()
        return this
    }
    processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) {
        this.f_collidableDestroyableDamageableLayer.special2_2(l_allbinaryLayerManager, l_gameKeyEvent)
    }
}


