; Generated Code Do Not Modify
; package org.allbinary.game.configuration.feature

class TouchFeatureFactory extends JObject {
    f_TOUCH_ENABLED := JNull
    f_SHOW_SCREEN_BUTTONS := JNull
    f_AUTO_HIDE_SHOW_SCREEN_BUTTONS := JNull
    f_HIDE_SCREEN_BUTTONS := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TouchFeatureFactory")
            return
        TouchFeatureFactory.f_instance := TouchFeatureFactory().jinit_TouchFeatureFactory_0()
    }

    initFields_TouchFeatureFactory() {
        this.f_TOUCH_ENABLED := TouchFeature().jinit_TouchFeature_1("Touch Enabled")
        this.f_SHOW_SCREEN_BUTTONS := TouchFeature().jinit_TouchFeature_1("Show")
        this.f_AUTO_HIDE_SHOW_SCREEN_BUTTONS := TouchFeature().jinit_TouchFeature_1("Auto Hide (One Level)")
        this.f_HIDE_SCREEN_BUTTONS := TouchFeature().jinit_TouchFeature_1("Hide")
    }
    static getInstance_0() {
        return TouchFeatureFactory.f_instance
    }
    jinit_TouchFeatureFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TouchFeatureFactory()
        return this
    }
}


