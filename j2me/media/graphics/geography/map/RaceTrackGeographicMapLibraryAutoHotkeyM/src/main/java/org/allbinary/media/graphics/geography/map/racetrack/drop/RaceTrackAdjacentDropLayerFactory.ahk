; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack.drop

class RaceTrackAdjacentDropLayerFactory extends JObject {
    f_list := JNull
    f_basicArrayListUtil := JNull
    static f_DROP_LAYER_FACTORY := JNull

    static __New() {
        if (this.Prototype.__Class != "RaceTrackAdjacentDropLayerFactory")
            return
        RaceTrackAdjacentDropLayerFactory.f_DROP_LAYER_FACTORY := RaceTrackAdjacentDropLayerFactory().jinit_RaceTrackAdjacentDropLayerFactory_0()
    }

    initFields_RaceTrackAdjacentDropLayerFactory() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_basicArrayListUtil := BasicArrayListUtil.getInstance_0()
    }
    jinit_RaceTrackAdjacentDropLayerFactory_0() {
        this.jinit_JObject_0()
        this.initFields_RaceTrackAdjacentDropLayerFactory()
        return this
    }
    clear_0() {
        this.f_list.clear_0()
    }
    static getInstance_0() {
        return RaceTrackAdjacentDropLayerFactory.f_DROP_LAYER_FACTORY
    }
    getSize_0() {
        return this.f_list.size_0()
    }
    getRandomInstance_0() {
        return this.f_basicArrayListUtil.getRandom_1(this.f_list)
    }
    add_1(l_layerInterfaceFactoryInterface) {
        this.f_list.add_1(l_layerInterfaceFactoryInterface)
    }
}


