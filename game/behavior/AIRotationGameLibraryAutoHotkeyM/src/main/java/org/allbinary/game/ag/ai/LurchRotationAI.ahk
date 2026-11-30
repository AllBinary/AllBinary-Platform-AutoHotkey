; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai

class LurchRotationAI extends LurchAI {
    f_rotationAnimationInterface := JNull

    initFields_LurchRotationAI() {
    }
    jinit_LurchRotationAI_2(l_ownerLayerInterface, l_gameInput) {
        this.jinit_LurchAI_2(l_ownerLayerInterface, l_gameInput)
        this.initFields_LurchRotationAI()
        l_rotationAnimationInterfaceCompositeInterface := this.getOwnerLayerInterface_0()
        this.f_rotationAnimationInterface := l_rotationAnimationInterfaceCompositeInterface.getRotationAnimationInterface_0()
        this.update_0()
        return this
    }
    reverse_0() {
        super.reverse_0()
        this.update_0()
    }
    update_0() {
        if ((JR.eq(this.f_currentRelativeAngle, 0))) {
            l_rotationAnimationInterface := this.f_rotationAnimationInterface
            l_angleIncrementInfo := l_rotationAnimationInterface.getAngleInfoP_0().getAngleIncrementInfo_0()
            l_rotationAnimationInterfaceCompositeInterface := this.getOwnerLayerInterface_0()
            l_rotationAnimationInterfaceCompositeInterface.setFrame_1(l_angleIncrementInfo.f_RIGHT_FRAME.intValue_0())
        } else if ((JR.eq(this.f_currentRelativeAngle, 180))) {
            l_rotationAnimationInterface := this.f_rotationAnimationInterface
            l_angleIncrementInfo := l_rotationAnimationInterface.getAngleInfoP_0().getAngleIncrementInfo_0()
            l_rotationAnimationInterfaceCompositeInterface := this.getOwnerLayerInterface_0()
            l_rotationAnimationInterfaceCompositeInterface.setFrame_1(l_angleIncrementInfo.f_LEFT_FRAME.intValue_0())
        }
    }
}


