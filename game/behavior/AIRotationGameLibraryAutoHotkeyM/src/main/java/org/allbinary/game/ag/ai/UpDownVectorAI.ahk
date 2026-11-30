; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai

class UpDownVectorAI extends BasicAI {
    f_velocityInterface := JNull
    f_index := 0

    initFields_UpDownVectorAI() {
        this.f_index := 0
    }
    jinit_UpDownVectorAI_2(l_ownerLayerInterface, l_gameInput) {
        this.jinit_BasicAI_2(l_ownerLayerInterface, l_gameInput)
        this.initFields_UpDownVectorAI()
        l_velocityInterfaceCompositeInterface := this.getOwnerLayerInterface_0()
        this.f_velocityInterface := l_velocityInterfaceCompositeInterface.getVelocityProperties_0()
        this.f_velocityInterface.getVelocityYBasicDecimalP_0().setint_1(0)
        return this
    }
    processAI_1(l_allBinaryLayerManager) {
        l_y := JR.i32(this.getOwnerLayerInterface_0().getHeight_0() * 270)
        if ((this.f_index < 5)) {
            l_basicDecimal := this.f_velocityInterface.getVelocityYBasicDecimalP_0()
            l_basicDecimal.setint_1(0)
            l_basicDecimal.addint_1(l_y)
            this.f_index++
        } else if ((this.f_index < 10)) {
            l_basicDecimal := this.f_velocityInterface.getVelocityYBasicDecimalP_0()
            l_basicDecimal.setint_1(0)
            l_basicDecimal.subtractint_1(l_y)
            this.f_index++
        } else {
            this.f_index := 0
            this.processAI_1(l_allBinaryLayerManager)
        }
    }
}


