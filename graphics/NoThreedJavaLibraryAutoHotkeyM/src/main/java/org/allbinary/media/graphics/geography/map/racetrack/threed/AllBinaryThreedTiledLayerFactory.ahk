; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack.threed

class AllBinaryThreedTiledLayerFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AllBinaryThreedTiledLayerFactory")
            return
        AllBinaryThreedTiledLayerFactory.f_instance := AllBinaryThreedTiledLayerFactory().jinit_AllBinaryThreedTiledLayerFactory_0()
    }

    initFields_AllBinaryThreedTiledLayerFactory() {
    }

    jinit_AllBinaryThreedTiledLayerFactory_0() {
        this.jinit_JObject_0()
        this.initFields_AllBinaryThreedTiledLayerFactory()
        return this
    }
    static getInstance_0() {
        return AllBinaryThreedTiledLayerFactory.f_instance
    }
    getInstance_2(l_raceTrackInfo, l_raceTrackData) {
        throw JR.throwable(Exception().jinit_Exception_1("No Threed"))
    }
}


