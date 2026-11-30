; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai.tactical

class LurchAI extends BasicAI {
    f_currentRelativeAngle := 0
    f_currentSpeed := 0

    initFields_LurchAI() {
        this.f_currentRelativeAngle := 0
    }
    jinit_LurchAI_2(l_ownerLayerInterface, l_gameInput) {
        this.jinit_BasicAI_2(l_ownerLayerInterface, l_gameInput)
        this.initFields_LurchAI()
        return this
    }
    processAI_1(l_allBinaryLayerManager) {
        if ((this.f_currentSpeed == JR.i32(-(1)))) {
            this.f_currentSpeed := 5
        } else {
            this.f_currentSpeed := JR.i32(-(1))
        }
        l_ownerLayerInterface := this.getOwnerLayerInterface_0()
        l_x := l_ownerLayerInterface.getXP_0()
        if ((JR.i32(l_ownerLayerInterface.getXP_0() - this.f_currentSpeed) <= 0)) {
            this.reverse_0()
            this.drop_0()
        }
        if ((JR.i32(l_ownerLayerInterface.getX2_0() + this.f_currentSpeed) > DisplayInfoSingleton.getInstance_0().getLastWidth_0())) {
            this.reverse_0()
            this.accelerate_0()
            this.drop_0()
        }
        if ((this.f_currentRelativeAngle == 0)) {
            l_x := JR.i32(l_x + this.f_currentSpeed)
        } else if ((this.f_currentRelativeAngle == 180)) {
            l_x := JR.i32(l_x - this.f_currentSpeed)
        }
        l_ownerLayerInterface.setPosition_3(l_x, l_ownerLayerInterface.getYP_0(), l_ownerLayerInterface.getZP_0())
        if ((this.f_currentRelativeAngle == 0)) {
            super.processKeyAI_1(Canvas.f_KEY_NUM0)
        } else if ((this.f_currentRelativeAngle == 180)) {
            super.processKeyAI_1(Canvas.f_KEY_POUND)
        }
    }
    reverse_0() {
        if ((this.f_currentRelativeAngle == 180)) {
            this.f_currentRelativeAngle := 0
        } else if ((this.f_currentRelativeAngle == 0)) {
            this.f_currentRelativeAngle := 180
        }
    }
    accelerate_0() {
        if ((this.f_currentSpeed < 20)) {
            this.f_currentSpeed++
        }
    }
    drop_0() {
        l_ownerLayerInterface := this.getOwnerLayerInterface_0()
        l_y := l_ownerLayerInterface.getYP_0()
        if ((JR.i32(l_ownerLayerInterface.getY2_0() + l_ownerLayerInterface.getHeight_0()) > DisplayInfoSingleton.getInstance_0().getLastHeight_0())) {
            l_y := 0
        } else {
            l_y := JR.i32(l_y + JR.i32(l_ownerLayerInterface.getHeight_0() + 1))
        }
        l_ownerLayerInterface.setPosition_3(l_ownerLayerInterface.getXP_0(), l_y, l_ownerLayerInterface.getZP_0())
    }
}


