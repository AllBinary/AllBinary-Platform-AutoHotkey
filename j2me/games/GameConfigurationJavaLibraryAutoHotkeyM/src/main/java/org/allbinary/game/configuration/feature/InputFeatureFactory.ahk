; Generated Code Do Not Modify
; package org.allbinary.game.configuration.feature

class InputFeatureFactory extends JObject {
    f_REMOVE_DUPLICATE_KEY_PRESSES := JNull
    f_INPUT_MAPPING := JNull
    f_MULTI_KEY_PRESS := JNull
    f_SINGLE_KEY_REPEAT_PRESS := JNull
    f_SINGLE_KEY_PRESS := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "InputFeatureFactory")
            return
        InputFeatureFactory.f_instance := InputFeatureFactory().jinit_InputFeatureFactory_0()
    }

    initFields_InputFeatureFactory() {
        this.f_REMOVE_DUPLICATE_KEY_PRESSES := InputFeature().jinit_InputFeature_1("Remove Duplicate Key Presses")
        this.f_INPUT_MAPPING := InputFeature().jinit_InputFeature_1("Input Mapping")
        this.f_MULTI_KEY_PRESS := InputFeature().jinit_InputFeature_1("Multi Key Press")
        this.f_SINGLE_KEY_REPEAT_PRESS := InputFeature().jinit_InputFeature_1("Single Key Repeat Press")
        this.f_SINGLE_KEY_PRESS := InputFeature().jinit_InputFeature_1("Single Key Press")
    }
    static getInstance_0() {
        return InputFeatureFactory.f_instance
    }
    jinit_InputFeatureFactory_0() {
        this.jinit_JObject_0()
        this.initFields_InputFeatureFactory()
        return this
    }
    isSingleKeyProcessing_0() {
        l_features := Features.getInstance_0()
        if ((l_features.isFeature_1(this.f_SINGLE_KEY_REPEAT_PRESS) || l_features.isFeature_1(this.f_SINGLE_KEY_PRESS))) {
            return true
        } else {
            return false
        }
    }
}


