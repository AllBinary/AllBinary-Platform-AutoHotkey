; Generated Code Do Not Modify
; package org.allbinary.game.layer.pickup

class PickedUpLayerInterfaceFactoryBase extends JObject {
    static jinterfaces := " PickedUpLayerInterfaceFactoryInterface "
    static f_NULL_PICKED_UP_LAYER_FACTORY_BASE := JNull

    static __New() {
        if (this.Prototype.__Class != "PickedUpLayerInterfaceFactoryBase")
            return
        PickedUpLayerInterfaceFactoryBase.f_NULL_PICKED_UP_LAYER_FACTORY_BASE := PickedUpLayerInterfaceFactoryBase().jinit_PickedUpLayerInterfaceFactoryBase_0()
    }

    initFields_PickedUpLayerInterfaceFactoryBase() {
    }

    jinit_PickedUpLayerInterfaceFactoryBase_0() {
        this.jinit_JObject_0()
        this.initFields_PickedUpLayerInterfaceFactoryBase()
        return this
    }
    getIconLayer_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getAnimationInterface_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getPickedUpLayerType_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
}


