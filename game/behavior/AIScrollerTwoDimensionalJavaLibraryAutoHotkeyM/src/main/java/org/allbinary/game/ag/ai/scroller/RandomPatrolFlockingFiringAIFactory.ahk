; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai.scroller

class RandomPatrolFlockingFiringAIFactory extends JObject {
    static jinterfaces := " ArtificialIntelligenceInterfaceFactoryInterface "

    initFields_RandomPatrolFlockingFiringAIFactory() {
    }

    jinit_RandomPatrolFlockingFiringAIFactory_0() {
        this.jinit_JObject_0()
        this.initFields_RandomPatrolFlockingFiringAIFactory()
        return this
    }
    getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) {
        l_artificialIntelligenceInterface := JR.newArray(2, JNull)
        l_artificialIntelligenceInterface[1] := RandomPatrolAI().jinit_RandomPatrolAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
        l_artificialIntelligenceInterface[2] := TimedFireAI().jinit_TimedFireAI_3(1800, l_ownerLayerInterface, l_gameInput)
        return ArrayAI().jinit_ArrayAI_3(l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput)
    }
}


