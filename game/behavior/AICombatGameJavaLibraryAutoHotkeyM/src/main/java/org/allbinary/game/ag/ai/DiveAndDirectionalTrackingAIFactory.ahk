; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai

class DiveAndDirectionalTrackingAIFactory extends JObject {
    static jinterfaces := " ArtificialIntelligenceInterfaceFactoryInterface "

    initFields_DiveAndDirectionalTrackingAIFactory() {
    }

    jinit_DiveAndDirectionalTrackingAIFactory_0() {
        this.jinit_JObject_0()
        this.initFields_DiveAndDirectionalTrackingAIFactory()
        return this
    }
    getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) {
        l_visitorCanBeNull := l_hashtable.get_1(BasicAI.f_AI_VISITOR)
        if ((l_visitorCanBeNull == JNull)) {
            l_visitorCanBeNull := ThrustAIVisitorFactory.getInstance_0()
        }
        l_hashtable2 := BasicProbabilityAIDataFactory().jinit_BasicProbabilityAIDataFactory_0().getInstance_0()
        l_hashtable2.put_2(BasicAI.f_AI_VISITOR, LastKeyAIVisitorFactory.getInstance_0())
        l_artificialIntelligenceInterface := BasicRandomAIFactory().jinit_BasicRandomAIFactory_0().getInstance_3(l_hashtable2, l_ownerLayerInterface, l_gameInput)
        return DiveAndDirectionalTrackingAI().jinit_DiveAndDirectionalTrackingAI_4(l_ownerLayerInterface, l_artificialIntelligenceInterface, l_gameInput, l_visitorCanBeNull)
    }
}


