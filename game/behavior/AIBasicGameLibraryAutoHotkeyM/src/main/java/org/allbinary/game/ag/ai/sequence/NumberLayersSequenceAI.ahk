; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai.sequence

class NumberLayersSequenceAI extends SequenceAI {
    f_numberOfLayersLeft := 0

    initFields_NumberLayersSequenceAI() {
    }
    jinit_NumberLayersSequenceAI_4(l_numberOfEnemiesLeft, l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput) {
        this.jinit_SequenceAI_3(l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput)
        this.initFields_NumberLayersSequenceAI()
        this.f_numberOfLayersLeft := l_numberOfEnemiesLeft
        return this
    }
    processAI_1(l_allBinaryLayerManager) {
        if ((this.getIndex_0() == 0)) {
            if ((l_allBinaryLayerManager.getSize_0() < this.f_numberOfLayersLeft)) {
                this.setIndex_1(1)
            }
        }
        super.processAI_1(l_allBinaryLayerManager)
    }
}


