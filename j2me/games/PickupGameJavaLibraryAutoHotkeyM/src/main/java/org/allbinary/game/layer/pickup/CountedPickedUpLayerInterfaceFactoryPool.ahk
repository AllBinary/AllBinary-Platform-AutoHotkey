; Generated Code Do Not Modify
; package org.allbinary.game.layer.pickup

class CountedPickedUpLayerInterfaceFactoryPool extends JObject {
    f_list := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "CountedPickedUpLayerInterfaceFactoryPool")
            return
        CountedPickedUpLayerInterfaceFactoryPool.f_SINGLETON := CountedPickedUpLayerInterfaceFactoryPool().jinit_CountedPickedUpLayerInterfaceFactoryPool_0()
    }

    initFields_CountedPickedUpLayerInterfaceFactoryPool() {
    }
    jinit_CountedPickedUpLayerInterfaceFactoryPool_0() {
        this.jinit_JObject_0()
        this.initFields_CountedPickedUpLayerInterfaceFactoryPool()
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
        return this
    }
    getList_0() {
        return this.f_list
    }
    static getInstance_0() {
        return CountedPickedUpLayerInterfaceFactoryPool.f_SINGLETON
    }
    static init_0() {
        CountedPickedUpLayerInterfaceFactoryPool.f_SINGLETON := CountedPickedUpLayerInterfaceFactoryPool().jinit_CountedPickedUpLayerInterfaceFactoryPool_0()
    }
}


