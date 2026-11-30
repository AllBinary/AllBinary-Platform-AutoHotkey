; Generated Code Do Not Modify
; package org.allbinary.game.layer.special

class SpecialAnalogRightTriggerGameInputProcessor extends SpecialGameInputProcessor {

    initFields_SpecialAnalogRightTriggerGameInputProcessor() {
    }
    jinit_SpecialAnalogRightTriggerGameInputProcessor_1(l_collidableDestroyableDamageableLayer) {
        this.jinit_SpecialGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
        this.initFields_SpecialAnalogRightTriggerGameInputProcessor()
        return this
    }
    processAnalog_3(l_allbinaryLayerManager, l_gameKeyEvent, l_yAnalogValue) {
        this.f_collidableDestroyableDamageableLayer.rightTrigger_3(l_allbinaryLayerManager, l_gameKeyEvent, l_yAnalogValue)
    }
}


