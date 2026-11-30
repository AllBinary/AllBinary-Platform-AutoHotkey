; Generated Code Do Not Modify
; package org.allbinary.game.layer.special

class SpecialStrafeRightGameInputInterfaceProcessor extends SpecialGameInputInterfaceProcessor {

    initFields_SpecialStrafeRightGameInputInterfaceProcessor() {
    }
    jinit_SpecialStrafeRightGameInputInterfaceProcessor_1(l_collidableDestroyableDamageableLayer) {
        this.jinit_SpecialGameInputInterfaceProcessor_1(l_collidableDestroyableDamageableLayer)
        this.initFields_SpecialStrafeRightGameInputInterfaceProcessor()
        return this
    }
    processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) {
        this.f_specialGameInputInterface.strafeRight_0()
    }
}


