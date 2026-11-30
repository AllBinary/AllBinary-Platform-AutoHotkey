; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai.tactical

class HorizontalManeuverAIFactory extends JObject {
    static jinterfaces := " ArtificialIntelligenceInterfaceFactoryInterface "

    initFields_HorizontalManeuverAIFactory() {
    }

    jinit_HorizontalManeuverAIFactory_0() {
        this.jinit_JObject_0()
        this.initFields_HorizontalManeuverAIFactory()
        return this
    }
    getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) {
        return HorizontalManeuverAI().jinit_HorizontalManeuverAI_2(l_ownerLayerInterface, l_gameInput)
    }
}


