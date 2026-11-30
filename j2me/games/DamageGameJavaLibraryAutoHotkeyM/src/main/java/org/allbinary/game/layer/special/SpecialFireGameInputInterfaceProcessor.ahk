; Generated Code Do Not Modify
; package org.allbinary.game.layer.special

class SpecialFireGameInputInterfaceProcessor extends SpecialGameInputInterfaceProcessor {

    initFields_SpecialFireGameInputInterfaceProcessor() {
    }
    jinit_SpecialFireGameInputInterfaceProcessor_1(l_collidableDestroyableDamageableLayer) {
        this.jinit_SpecialGameInputInterfaceProcessor_1(l_collidableDestroyableDamageableLayer)
        this.initFields_SpecialFireGameInputInterfaceProcessor()
        return this
    }
    processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) {
        this.f_specialGameInputInterface.fire_2(l_allbinaryLayerManager, l_gameKeyEvent)
    }
}


