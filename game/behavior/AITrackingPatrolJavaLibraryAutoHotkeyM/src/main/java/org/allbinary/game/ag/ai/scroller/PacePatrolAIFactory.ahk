; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai.scroller

class PacePatrolAIFactory extends JObject {
    static jinterfaces := " ArtificialIntelligenceInterfaceFactoryInterface "

    initFields_PacePatrolAIFactory() {
    }

    jinit_PacePatrolAIFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PacePatrolAIFactory()
        return this
    }
    getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) {
        l_hashtable.put_2(BasePatrolAI.f_MAX_DISTANCE, SmallIntegerSingletonFactory.getInstance_0().getAt_1(220))
        return PacePatrolAI().jinit_PacePatrolAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
    }
}


