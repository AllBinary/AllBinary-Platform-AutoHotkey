; Generated Code Do Not Modify
; package org.allbinary.game.layer.pickup

class PickedUpLayerInterfaceFactory extends PickedUpLayerInterfaceFactoryBase {
    f_pickedUpLayerType := JNull
    f_iconLayer := JNull
    f_animationInterface := JNull

    initFields_PickedUpLayerInterfaceFactory() {
    }
    jinit_PickedUpLayerInterfaceFactory_3(l_pickeUpLayerType, l_iconLayer, l_animationInterface) {
        this.jinit_PickedUpLayerInterfaceFactoryBase_0()
        this.initFields_PickedUpLayerInterfaceFactory()
        this.f_pickedUpLayerType := l_pickeUpLayerType
        this.f_animationInterface := l_animationInterface
        this.f_iconLayer := l_iconLayer
        return this
    }
    getIconLayer_0() {
        return this.f_iconLayer
    }
    getAnimationInterface_0() {
        return this.f_animationInterface
    }
    getPickedUpLayerType_0() {
        return this.f_pickedUpLayerType
    }
}


