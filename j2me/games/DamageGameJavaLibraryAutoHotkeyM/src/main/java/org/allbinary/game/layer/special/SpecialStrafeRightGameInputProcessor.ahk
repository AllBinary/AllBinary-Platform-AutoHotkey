; Generated Code Do Not Modify
; package org.allbinary.game.layer.special

class SpecialStrafeRightGameInputProcessor extends SpecialGameInputProcessor {

    initFields_SpecialStrafeRightGameInputProcessor() {
    }
    jinit_SpecialStrafeRightGameInputProcessor_1(l_collidableDestroyableDamageableLayer) {
        this.jinit_SpecialGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
        this.initFields_SpecialStrafeRightGameInputProcessor()
        return this
    }
    processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) {
        this.f_collidableDestroyableDamageableLayer.strafeRight_0()
    }
}


