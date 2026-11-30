; Generated Code Do Not Modify
; package org.allbinary.game.layer.special

class SpecialAnalogRightGameInputProcessor extends SpecialGameInputProcessor {

    initFields_SpecialAnalogRightGameInputProcessor() {
    }
    jinit_SpecialAnalogRightGameInputProcessor_1(l_collidableDestroyableDamageableLayer) {
        this.jinit_SpecialGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
        this.initFields_SpecialAnalogRightGameInputProcessor()
        return this
    }
    processAnalog_3(l_allbinaryLayerManager, l_gameKeyEvent, l_xAnalogValue) {
        this.f_collidableDestroyableDamageableLayer.rightAnalog_1(l_xAnalogValue)
    }
}


