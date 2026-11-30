; Generated Code Do Not Modify
; package org.allbinary.game.layer.drop

class DropLayerFactory extends JObject {
    f_list := JNull
    f_basicArrayListUtil := JNull
    static f_DROP_LAYER_FACTORY := JNull

    static __New() {
        if (this.Prototype.__Class != "DropLayerFactory")
            return
        DropLayerFactory.f_DROP_LAYER_FACTORY := DropLayerFactory().jinit_DropLayerFactory_0()
    }

    initFields_DropLayerFactory() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_basicArrayListUtil := BasicArrayListUtil.getInstance_0()
    }
    jinit_DropLayerFactory_0() {
        this.jinit_JObject_0()
        this.initFields_DropLayerFactory()
        return this
    }
    clear_0() {
        this.f_list.clear_0()
    }
    static getInstance_0() {
        return DropLayerFactory.f_DROP_LAYER_FACTORY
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
    getList_0() {
        return this.f_list
    }
}


