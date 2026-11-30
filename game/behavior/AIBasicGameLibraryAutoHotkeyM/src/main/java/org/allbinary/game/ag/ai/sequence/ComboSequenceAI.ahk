; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai.sequence

class ComboSequenceAI extends SequenceAI {

    initFields_ComboSequenceAI() {
    }
    jinit_ComboSequenceAI_3(l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput) {
        this.jinit_SequenceAI_3(l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput)
        this.initFields_ComboSequenceAI()
        return this
    }
    processAI_1(l_allBinaryLayerManager) {
        l_artificialIntelligenceInterfaceArray := this.getArtificialIntelligenceInterface_0()
        l_size := l_artificialIntelligenceInterfaceArray.Length
        l_index := 0
        jforN70249 := true
        while ((jforN70249 ? (jforN70249 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            this.setIndex_1(l_index)
            super.processAI_1(l_allBinaryLayerManager)
        }
    }
}


