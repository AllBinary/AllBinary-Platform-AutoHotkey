; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai.scroller

class TerrainPatrolAIFactory extends JObject {
    static jinterfaces := " ArtificialIntelligenceInterfaceFactoryInterface "

    initFields_TerrainPatrolAIFactory() {
    }

    jinit_TerrainPatrolAIFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TerrainPatrolAIFactory()
        return this
    }
    getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) {
        l_hashtable.put_2(BasePatrolAI.f_MAX_DISTANCE, SmallIntegerSingletonFactory.getInstance_0().getAt_1(220))
        return TerrainPatrolAI().jinit_TerrainPatrolAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
    }
}


