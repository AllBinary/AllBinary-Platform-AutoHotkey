; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai

class NullAIFactory extends JObject {
    static jinterfaces := " ArtificialIntelligenceInterfaceFactoryInterface "
    static f_NULL_AI := JNull

    static __New() {
        if (this.Prototype.__Class != "NullAIFactory")
            return
        NullAIFactory.f_NULL_AI := NullAI().jinit_NullAI_0()
    }

    initFields_NullAIFactory() {
    }

    jinit_NullAIFactory_0() {
        this.jinit_JObject_0()
        this.initFields_NullAIFactory()
        return this
    }
    getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) {
        return NullAIFactory.f_NULL_AI
    }
    static getInstance_0() {
        return NullAIFactory.f_NULL_AI
    }
}


