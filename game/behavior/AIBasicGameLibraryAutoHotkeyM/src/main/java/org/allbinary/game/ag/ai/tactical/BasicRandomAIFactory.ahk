; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai.tactical

class BasicRandomAIFactory extends JObject {
    static jinterfaces := " ArtificialIntelligenceInterfaceFactoryInterface "

    initFields_BasicRandomAIFactory() {
    }

    jinit_BasicRandomAIFactory_0() {
        this.jinit_JObject_0()
        this.initFields_BasicRandomAIFactory()
        return this
    }
    getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) {
        l_visitor := l_hashtable.get_1(BasicAI.f_AI_VISITOR)
        if ((l_visitor == JNull)) {
            throw JR.throwable(Exception().jinit_Exception_1("No Visitor Provided"))
        }
        l_inputProbability := l_hashtable.get_1(InputProbability.f_INPUT_PROBABILITY)
        return BasicRandomAI().jinit_BasicRandomAI_4(l_ownerLayerInterface, l_gameInput, l_inputProbability, l_visitor)
    }
}


