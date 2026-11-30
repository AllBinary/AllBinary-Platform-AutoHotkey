; Generated Code Do Not Modify
; package org.allbinary.game.layer.special

class SpecialAnalogDownGameInputProcessor extends SpecialGameInputProcessor {

    initFields_SpecialAnalogDownGameInputProcessor() {
    }
    jinit_SpecialAnalogDownGameInputProcessor_1(l_collidableDestroyableDamageableLayer) {
        this.jinit_SpecialGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
        this.initFields_SpecialAnalogDownGameInputProcessor()
        return this
    }
    processAnalog_3(l_allbinaryLayerManager, l_gameKeyEvent, l_yAnalogValue) {
        this.f_collidableDestroyableDamageableLayer.downAnalog_1(l_yAnalogValue)
    }
}


