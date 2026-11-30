; Generated Code Do Not Modify
; package org.allbinary.game.layer.special

class SpecialAnalogUpGameInputProcessor extends SpecialGameInputProcessor {

    initFields_SpecialAnalogUpGameInputProcessor() {
    }
    jinit_SpecialAnalogUpGameInputProcessor_1(l_collidableDestroyableDamageableLayer) {
        this.jinit_SpecialGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
        this.initFields_SpecialAnalogUpGameInputProcessor()
        return this
    }
    processAnalog_3(l_allbinaryLayerManager, l_gameKeyEvent, l_yAnalogValue) {
        this.f_collidableDestroyableDamageableLayer.upAnalog_1(l_yAnalogValue)
    }
}


