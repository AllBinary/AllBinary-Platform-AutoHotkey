; Generated Code Do Not Modify
; package org.allbinary.game.layer.special

class SpecialAnalogLeftGameInputProcessor extends SpecialGameInputProcessor {

    initFields_SpecialAnalogLeftGameInputProcessor() {
    }
    jinit_SpecialAnalogLeftGameInputProcessor_1(l_collidableDestroyableDamageableLayer) {
        this.jinit_SpecialGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
        this.initFields_SpecialAnalogLeftGameInputProcessor()
        return this
    }
    processAnalog_3(l_allbinaryLayerManager, l_gameKeyEvent, l_xAnalogValue) {
        this.f_collidableDestroyableDamageableLayer.leftAnalog_1(l_xAnalogValue)
    }
}


