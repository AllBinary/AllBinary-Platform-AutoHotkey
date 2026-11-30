; Generated Code Do Not Modify
; package org.allbinary.game.layer.drop

class PlacedLayerFactory extends JObject {
    f_list := JNull
    f_basicArrayListUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PlacedLayerFactory")
            return
        PlacedLayerFactory.f_instance := PlacedLayerFactory().jinit_PlacedLayerFactory_0()
    }

    initFields_PlacedLayerFactory() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_basicArrayListUtil := BasicArrayListUtil.getInstance_0()
    }
    jinit_PlacedLayerFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PlacedLayerFactory()
        return this
    }
    clear_0() {
        this.f_list.clear_0()
    }
    static getInstance_0() {
        return PlacedLayerFactory.f_instance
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


