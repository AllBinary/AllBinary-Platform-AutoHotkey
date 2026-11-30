; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai.sequence

class SequenceAI extends ArrayAI {
    f_index := 0
    static f_SEQUENCE_AI := "Sequence AI"

    initFields_SequenceAI() {
    }
    jinit_SequenceAI_3(l_artificialIntelligenceInterfaceArray, l_ownerLayerInterface, l_gameInput) {
        this.jinit_ArrayAI_3(l_artificialIntelligenceInterfaceArray, l_ownerLayerInterface, l_gameInput)
        this.initFields_SequenceAI()
        return this
    }
    processAI_1(l_allBinaryLayerManager) {
        this.getArtificialIntelligenceInterface_0()[this.f_index + 1].processAI_1(l_allBinaryLayerManager)
    }
    next_0() {
        this.f_index++
        l_artificialIntelligenceInterface := this.getSelectedArtificialIntelligenceInterface_0()
        if ((l_artificialIntelligenceInterface.getId_0() == ArtificialIntelligence.f_AI_ID)) {
            l_artificialIntelligenceTransitionInterface := l_artificialIntelligenceInterface
            l_artificialIntelligenceTransitionInterface.transition_0()
        }
    }
    getIndex_0() {
        return this.f_index
    }
    setIndex_1(l_index) {
        this.f_index := l_index
    }
    getSelectedArtificialIntelligenceInterface_0() {
        return this.getArtificialIntelligenceInterface_0()[this.f_index + 1]
    }
    getName_0() {
        return SequenceAI.f_SEQUENCE_AI
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(super.toString_0())
        l_stringBuffer.append_1(" Selected AI: ")
        l_stringBuffer.append_1(StringUtil.getInstance_0().toString_1(this.getSelectedArtificialIntelligenceInterface_0()))
        return l_stringBuffer.toString_0()
    }
}


