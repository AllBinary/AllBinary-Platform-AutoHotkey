; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai

class NumberOnOwnGroupSequenceAI extends SequenceAI {
    f_numberOnSameTeam := JNull

    initFields_NumberOnOwnGroupSequenceAI() {
    }
    jinit_NumberOnOwnGroupSequenceAI_4(l_numberOnSameTeam, l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput) {
        this.jinit_SequenceAI_3(l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput)
        this.initFields_NumberOnOwnGroupSequenceAI()
        this.f_numberOnSameTeam := l_numberOnSameTeam
        return this
    }
    processAI_1(l_allBinaryLayerManager) {
        l_layerInterface := this.getOwnerLayerInterface_0()
        l_index := this.getIndex_0()
        if ((this.f_numberOnSameTeam.Length > l_index)) {
            l_size := GroupLayerManagerListener.getInstance_0().getGroupSizeFromInterface_1(l_layerInterface)
            if ((this.f_numberOnSameTeam[l_index + 1].intValue_0() > l_size)) {
                this.next_0()
            }
        }
        super.processAI_1(l_allBinaryLayerManager)
    }
}


