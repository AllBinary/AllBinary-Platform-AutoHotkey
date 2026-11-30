; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai

class SpinnerAI extends BasicAI {
    f_isEven := false
    f_direction := JNull

    initFields_SpinnerAI() {
    }
    jinit_SpinnerAI_3(l_direction, l_ownerLayerInterface, l_gameInput) {
        this.jinit_BasicAI_2(l_ownerLayerInterface, l_gameInput)
        this.initFields_SpinnerAI()
        this.f_direction := l_direction
        return this
    }
    processAI_1(l_allBinaryLayerManager) {
        if (this.f_isEven) {
            super.processKeyAI_1(this.f_direction[1])
            this.f_isEven := false
        } else {
            super.processKeyAI_1(Canvas.f_KEY_NUM1)
            this.f_isEven := true
        }
    }
}


