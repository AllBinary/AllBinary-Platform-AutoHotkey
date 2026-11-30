; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai

class HorizontaRotationManeuverAI extends BasicAI {
    static jinterfaces := " ArtificialIntelligenceTransitionInterface "
    f_circularIndexUtil := JNull
    f_currentSpeedDivisor := 0
    f_rotationAnimationInterface := JNull
    f_baseVelocityInterface := JNull
    f_velocityInterface := JNull

    initFields_HorizontaRotationManeuverAI() {
        this.f_circularIndexUtil := CircularIndexUtil.createInstanceAt_2(10, JInteger.f_MAX_VALUE)
        this.f_currentSpeedDivisor := 5
    }
    jinit_HorizontaRotationManeuverAI_2(l_ownerLayerInterface, l_gameInput) {
        this.jinit_BasicAI_2(l_ownerLayerInterface, l_gameInput)
        this.initFields_HorizontaRotationManeuverAI()
        l_rotationAnimationInterfaceCompositeInterface := this.getOwnerLayerInterface_0()
        this.f_rotationAnimationInterface := l_rotationAnimationInterfaceCompositeInterface.getRotationAnimationInterface_0()
        l_velocityInterfaceCompositeInterface := this.getOwnerLayerInterface_0()
        this.f_baseVelocityInterface := l_velocityInterfaceCompositeInterface.getVelocityProperties_0()
        this.f_velocityInterface := this.f_baseVelocityInterface
        l_rotationAnimationInterface := this.f_rotationAnimationInterface
        l_angleIncrementInfo := l_rotationAnimationInterface.getAngleInfoP_0().getAngleIncrementInfo_0()
        l_rotationAnimationInterfaceCompositeInterface.setFrame_1(l_angleIncrementInfo.f_RIGHT_FRAME.intValue_0())
        return this
    }
    transition_0() {
        l_rotationAnimationInterface := this.f_rotationAnimationInterface
        l_angleIncrementInfo := l_rotationAnimationInterface.getAngleInfoP_0().getAngleIncrementInfo_0()
        l_rotationAnimationInterfaceCompositeInterface := this.getOwnerLayerInterface_0()
        l_rotationAnimationInterfaceCompositeInterface.setFrame_1(l_angleIncrementInfo.f_RIGHT_FRAME.intValue_0())
        l_allbinaryLayer := this.getOwnerLayerInterface_0()
        l_allbinaryLayer.setPosition_3(l_allbinaryLayer.getXP_0(), 1, l_allbinaryLayer.getZP_0())
    }
    processAI_1(l_allBinaryLayerManager) {
        l_rotationAnimationInterface := (this.f_rotationAnimationInterface)
        l_angleIncrementInfo := l_rotationAnimationInterface.getAngleInfoP_0().getAngleIncrementInfo_0()
        l_frame := this.f_rotationAnimationInterface.getFrame_0()
        l_ownerLayerInterface := this.getOwnerLayerInterface_0()
        if (((JR.i32(l_ownerLayerInterface.getXP_0() - l_ownerLayerInterface.getWidth_0()) <= 0) && (l_frame == l_angleIncrementInfo.f_LEFT_FRAME.intValue_0()))) {
            this.reverse_0()
            this.drop_0()
        }
        l_displayInfo := DisplayInfoSingleton.getInstance_0()
        if (((JR.i32(l_ownerLayerInterface.getX2_0() + l_ownerLayerInterface.getWidth_0()) > l_displayInfo.getLastWidth_0()) && (l_frame == l_angleIncrementInfo.f_RIGHT_FRAME.intValue_0()))) {
            this.reverse_0()
            this.accelerate_0()
            this.drop_0()
        }
        l_index := this.f_circularIndexUtil.getIndex_0()
        if (((Mod(l_index, this.f_currentSpeedDivisor) == 0) && (Mod(l_index, 2) == 0))) {
            super.processKeyAI_1(Canvas.f_UP)
            this.f_velocityInterface.limitMaxXYVelocity_1(JR.idiv(this.f_velocityInterface.getMaxForwardVelocity_0(), this.f_currentSpeedDivisor))
        }
        this.f_circularIndexUtil.next_0()
        if ((l_frame == l_angleIncrementInfo.f_LEFT_FRAME.intValue_0())) {
            super.processKeyAI_1(Canvas.f_KEY_NUM0)
        } else if ((l_frame == l_angleIncrementInfo.f_RIGHT_FRAME.intValue_0())) {
            super.processKeyAI_1(Canvas.f_KEY_POUND)
        }
    }
    reverse_0() {
        l_rotationAnimationInterface := this.f_rotationAnimationInterface
        l_angleIncrementInfo := l_rotationAnimationInterface.getAngleInfoP_0().getAngleIncrementInfo_0()
        l_frame := this.f_rotationAnimationInterface.getFrame_0()
        if ((l_frame == l_angleIncrementInfo.f_LEFT_FRAME.intValue_0())) {
            l_rotationAnimationInterfaceCompositeInterface := this.getOwnerLayerInterface_0()
            l_rotationAnimationInterfaceCompositeInterface.setFrame_1(l_angleIncrementInfo.f_RIGHT_FRAME.intValue_0())
            this.f_baseVelocityInterface.zero_0()
        } else if ((l_frame == l_angleIncrementInfo.f_RIGHT_FRAME.intValue_0())) {
            l_rotationAnimationInterfaceCompositeInterface := this.getOwnerLayerInterface_0()
            l_rotationAnimationInterfaceCompositeInterface.setFrame_1(l_angleIncrementInfo.f_LEFT_FRAME.intValue_0())
            this.f_baseVelocityInterface.zero_0()
        }
    }
    accelerate_0() {
        if ((this.f_currentSpeedDivisor > 1)) {
            this.f_currentSpeedDivisor--
        }
    }
    drop_0() {
        l_displayInfo := DisplayInfoSingleton.getInstance_0()
        l_ownerLayerInterface := this.getOwnerLayerInterface_0()
        l_y := l_ownerLayerInterface.getYP_0()
        if ((JR.i32(l_ownerLayerInterface.getY2_0() + l_ownerLayerInterface.getHeight_0()) > l_displayInfo.getLastHeight_0())) {
            l_y := 0
        } else {
            l_y := JR.i32(l_y + JR.i32(l_ownerLayerInterface.getHeight_0() + 1))
        }
        l_ownerLayerInterface.setPosition_3(l_ownerLayerInterface.getXP_0(), l_y, l_ownerLayerInterface.getZP_0())
    }
    getId_0() {
        return ArtificialIntelligence.f_AI_ID
    }
}


