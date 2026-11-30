; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai.scroller

class RandomPatrolAIFactory extends JObject {
    static jinterfaces := " ArtificialIntelligenceInterfaceFactoryInterface "

    initFields_RandomPatrolAIFactory() {
    }

    jinit_RandomPatrolAIFactory_0() {
        this.jinit_JObject_0()
        this.initFields_RandomPatrolAIFactory()
        return this
    }
    getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) {
        return RandomPatrolAI().jinit_RandomPatrolAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
    }
}


