; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack

class CustomMapGeneratorBaseFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CustomMapGeneratorBaseFactory")
            return
        CustomMapGeneratorBaseFactory.f_instance := CustomMapGeneratorBaseFactory().jinit_CustomMapGeneratorBaseFactory_0()
    }

    initFields_CustomMapGeneratorBaseFactory() {
    }
    static getInstance_0() {
        return CustomMapGeneratorBaseFactory.f_instance
    }
    jinit_CustomMapGeneratorBaseFactory_0() {
        this.jinit_JObject_0()
        this.initFields_CustomMapGeneratorBaseFactory()
        return this
    }
    create_1(l_raceTrackGeographicMap) {
        return CustomMapGeneratorBase().jinit_CustomMapGeneratorBase_0()
    }
}


