; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai

class ArrayAI extends BasicAI {
    f_artificialIntelligenceInterfaceArray := JNull

    initFields_ArrayAI() {
    }
    jinit_ArrayAI_3(l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput) {
        this.jinit_BasicAI_2(l_ownerLayerInterface, l_gameInput)
        this.initFields_ArrayAI()
        this.f_artificialIntelligenceInterfaceArray := l_artificialIntelligenceInterface
        return this
    }
    processAI_1(l_allBinaryLayerManager) {
        l_size := this.f_artificialIntelligenceInterfaceArray.Length
        l_index := 0
        jforN70199 := true
        while ((jforN70199 ? (jforN70199 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            this.f_artificialIntelligenceInterfaceArray[l_index + 1].processAI_1(l_allBinaryLayerManager)
        }
    }
    getArtificialIntelligenceInterface_0() {
        return this.f_artificialIntelligenceInterfaceArray
    }
}


