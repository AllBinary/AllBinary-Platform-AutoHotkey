; Generated Code Do Not Modify
; package org.allbinary.game.configuration.feature

class MainFeatureFactory extends JObject {
    f_FULL_SCREEN := JNull
    f_TITLE_BAR := JNull
    f_STATIC := JNull
    f_LOAD_ONDEMAND := JNull
    f_LOAD_ALL := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "MainFeatureFactory")
            return
        MainFeatureFactory.f_instance := MainFeatureFactory().jinit_MainFeatureFactory_0()
    }

    initFields_MainFeatureFactory() {
        this.f_FULL_SCREEN := Feature().jinit_Feature_1("Full Screen")
        this.f_TITLE_BAR := Feature().jinit_Feature_1("Title Bar")
        this.f_STATIC := Feature().jinit_Feature_1("Static Dependent Feature")
        this.f_LOAD_ONDEMAND := Feature().jinit_Feature_1("Load OnDemand")
        this.f_LOAD_ALL := Feature().jinit_Feature_1("Load All")
    }

    jinit_MainFeatureFactory_0() {
        this.jinit_JObject_0()
        this.initFields_MainFeatureFactory()
        return this
    }
    static getInstance_0() {
        return MainFeatureFactory.f_instance
    }
}


