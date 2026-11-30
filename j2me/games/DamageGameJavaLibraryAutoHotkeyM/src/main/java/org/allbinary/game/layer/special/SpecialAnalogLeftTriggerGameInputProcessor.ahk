; Generated Code Do Not Modify
; package org.allbinary.game.layer.special

class SpecialAnalogLeftTriggerGameInputProcessor extends SpecialGameInputProcessor {

    initFields_SpecialAnalogLeftTriggerGameInputProcessor() {
    }
    jinit_SpecialAnalogLeftTriggerGameInputProcessor_1(l_collidableDestroyableDamageableLayer) {
        this.jinit_SpecialGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
        this.initFields_SpecialAnalogLeftTriggerGameInputProcessor()
        return this
    }
    processAnalog_3(l_allbinaryLayerManager, l_gameKeyEvent, l_yAnalogValue) {
        this.f_collidableDestroyableDamageableLayer.leftTrigger_3(l_allbinaryLayerManager, l_gameKeyEvent, l_yAnalogValue)
    }
}


