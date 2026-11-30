; Generated Code Do Not Modify
; package org.allbinary.ai

class ArtificialIntelligence extends JObject {
    static jinterfaces := " ArtificialIntelligenceInterface "
    static f_AI_ID := 2
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ArtificialIntelligence")
            return
        ArtificialIntelligence.f_instance := ArtificialIntelligence().jinit_ArtificialIntelligence_0()
    }

    initFields_ArtificialIntelligence() {
    }
    static getInstance_0() {
        return ArtificialIntelligence.f_instance
    }
    jinit_ArtificialIntelligence_0() {
        this.jinit_JObject_0()
        this.initFields_ArtificialIntelligence()
        return this
    }
    processAI_1(l_layerManager) {
    }
    getId_0() {
        return 1
    }
}


