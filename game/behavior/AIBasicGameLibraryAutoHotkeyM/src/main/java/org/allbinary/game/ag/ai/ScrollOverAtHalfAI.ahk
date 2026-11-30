; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai

class ScrollOverAtHalfAI extends BasicAI {

    initFields_ScrollOverAtHalfAI() {
    }
    jinit_ScrollOverAtHalfAI_2(l_ownerLayerInterface, l_gameInput) {
        this.jinit_BasicAI_2(l_ownerLayerInterface, l_gameInput)
        this.initFields_ScrollOverAtHalfAI()
        return this
    }
    processAI_1(l_allBinaryLayerManager) {
        l_ownerLayerInterface := this.getOwnerLayerInterface_0()
        l_x := l_ownerLayerInterface.getXP_0()
        l_y := l_ownerLayerInterface.getYP_0()
        l_halfWidth := l_ownerLayerInterface.getHalfWidth_0()
        l_halfHeight := l_ownerLayerInterface.getHalfHeight_0()
        l_displayInfo := DisplayInfoSingleton.getInstance_0()
        if ((l_x > JR.i32(l_displayInfo.getLastWidth_0() - l_halfWidth))) {
            l_ownerLayerInterface.setPosition_3(JR.i32(l_halfWidth + 1), l_y, l_ownerLayerInterface.getZP_0())
        }
        if ((l_y > JR.i32(l_displayInfo.getLastHeight_0() - l_halfHeight))) {
            l_ownerLayerInterface.setPosition_3(l_x, JR.i32(l_halfHeight + 1), l_ownerLayerInterface.getZP_0())
        }
        if ((l_x < JR.i32(-(l_halfWidth)))) {
            l_ownerLayerInterface.setPosition_3(JR.i32(l_displayInfo.getLastWidth_0() - l_halfWidth), l_y, l_ownerLayerInterface.getZP_0())
        }
        if ((l_y < JR.i32(-(l_halfHeight)))) {
            l_ownerLayerInterface.setPosition_3(l_x, JR.i32(l_displayInfo.getLastHeight_0() - l_halfHeight), l_ownerLayerInterface.getZP_0())
        }
    }
}


