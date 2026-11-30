; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai

class ScrollOverXImmediateYStopAI extends BasicAI {

    initFields_ScrollOverXImmediateYStopAI() {
    }
    jinit_ScrollOverXImmediateYStopAI_2(l_ownerLayerInterface, l_gameInput) {
        this.jinit_BasicAI_2(l_ownerLayerInterface, l_gameInput)
        this.initFields_ScrollOverXImmediateYStopAI()
        return this
    }
    processAI_1(l_allBinaryLayerManager) {
        l_ownerLayerInterface := this.getOwnerLayerInterface_0()
        l_x := l_ownerLayerInterface.getXP_0()
        l_y := l_ownerLayerInterface.getYP_0()
        l_x2 := l_ownerLayerInterface.getX2_0()
        l_y2 := l_ownerLayerInterface.getY2_0()
        l_width := l_ownerLayerInterface.getWidth_0()
        l_height := l_ownerLayerInterface.getHeight_0()
        l_displayInfo := DisplayInfoSingleton.getInstance_0()
        if ((l_x2 > l_displayInfo.getLastWidth_0())) {
            l_ownerLayerInterface.setPosition_3(0, l_y, l_ownerLayerInterface.getZP_0())
        }
        if ((l_y2 > l_displayInfo.getLastHeight_0())) {
            l_ownerLayerInterface.setPosition_3(l_x, JR.i32(l_displayInfo.getLastHeight_0() - l_height), l_ownerLayerInterface.getZP_0())
        }
        if ((l_x < 0)) {
            l_ownerLayerInterface.setPosition_3(JR.i32(l_displayInfo.getLastWidth_0() - l_width), l_y, l_ownerLayerInterface.getZP_0())
        }
        if ((l_y < 0)) {
            l_ownerLayerInterface.setPosition_3(l_x, 0, l_ownerLayerInterface.getZP_0())
        }
    }
}


