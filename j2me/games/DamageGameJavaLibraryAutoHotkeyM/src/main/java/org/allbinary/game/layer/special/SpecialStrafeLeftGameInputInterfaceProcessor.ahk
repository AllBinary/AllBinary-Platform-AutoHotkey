; Generated Code Do Not Modify
; package org.allbinary.game.layer.special

class SpecialStrafeLeftGameInputInterfaceProcessor extends SpecialGameInputInterfaceProcessor {

    initFields_SpecialStrafeLeftGameInputInterfaceProcessor() {
    }
    jinit_SpecialStrafeLeftGameInputInterfaceProcessor_1(l_collidableDestroyableDamageableLayer) {
        this.jinit_SpecialGameInputInterfaceProcessor_1(l_collidableDestroyableDamageableLayer)
        this.initFields_SpecialStrafeLeftGameInputInterfaceProcessor()
        return this
    }
    processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) {
        this.f_specialGameInputInterface.strafeLeft_0()
    }
}


