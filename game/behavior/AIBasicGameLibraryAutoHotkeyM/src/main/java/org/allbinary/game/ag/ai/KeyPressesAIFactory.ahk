; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai

class KeyPressesAIFactory extends JObject {
    static jinterfaces := " ArtificialIntelligenceInterfaceFactoryInterface "

    initFields_KeyPressesAIFactory() {
    }

    jinit_KeyPressesAIFactory_0() {
        this.jinit_JObject_0()
        this.initFields_KeyPressesAIFactory()
        return this
    }
    getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) {
        l_isSingleKeyProcessing := InputFeatureFactory.getInstance_0().isSingleKeyProcessing_0()
        if (l_isSingleKeyProcessing) {
            return KeyPressesAI().jinit_KeyPressesAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
        } else {
            return MultiKeyPressesAI().jinit_MultiKeyPressesAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
        }
    }
}


