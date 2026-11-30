; Generated Code Do Not Modify
; package org.allbinary.game.configuration.feature

class MultiPlayerGameFeatureFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "MultiPlayerGameFeatureFactory")
            return
        MultiPlayerGameFeatureFactory.f_instance := MultiPlayerGameFeatureFactory().jinit_MultiPlayerGameFeatureFactory_0()
    }

    initFields_MultiPlayerGameFeatureFactory() {
    }
    static getInstance_0() {
        return MultiPlayerGameFeatureFactory.f_instance
    }
    jinit_MultiPlayerGameFeatureFactory_0() {
        this.jinit_JObject_0()
        this.initFields_MultiPlayerGameFeatureFactory()
        return this
    }
    addCommands_1(l_anyType) {
    }
}


