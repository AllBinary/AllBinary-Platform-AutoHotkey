; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai

class SpinnerAIFactory extends JObject {
    static jinterfaces := " ArtificialIntelligenceInterfaceFactoryInterface "

    initFields_SpinnerAIFactory() {
    }

    jinit_SpinnerAIFactory_0() {
        this.jinit_JObject_0()
        this.initFields_SpinnerAIFactory()
        return this
    }
    getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) {
        l_direction := [Canvas.f_LEFT]
        return SpinnerAI().jinit_SpinnerAI_3(l_direction, l_ownerLayerInterface, l_gameInput)
    }
}


