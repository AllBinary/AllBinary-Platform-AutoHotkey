; Generated Code Do Not Modify
; package org.allbinary.game.layer.pickup

class CountedPickedUpLayerInterfaceFactory extends PickedUpLayerInterfaceFactory {
    static jinterfaces := " CountedPickedUpLayerInterfaceFactoryInterface "
    f_id := 0
    static f_NULL_COUNTED_PICKUP_LAYER_FACTORY := JNull

    static __New() {
        if (this.Prototype.__Class != "CountedPickedUpLayerInterfaceFactory")
            return
        CountedPickedUpLayerInterfaceFactory.f_NULL_COUNTED_PICKUP_LAYER_FACTORY := CountedPickedUpLayerInterfaceFactory().jinit_CountedPickedUpLayerInterfaceFactory_3(PickedUpLayerTypeFactory.getInstance_0().f_NONE, IconLayer.f_NULL_ICON_LAYER, NullAnimationFactory.getFactoryInstance_0().getInstance_1(0))
    }

    initFields_CountedPickedUpLayerInterfaceFactory() {
    }
    jinit_CountedPickedUpLayerInterfaceFactory_3(l_pickeUpLayerType, l_iconLayer, l_animationInterface) {
        this.jinit_PickedUpLayerInterfaceFactory_3(l_pickeUpLayerType, l_iconLayer, l_animationInterface)
        this.initFields_CountedPickedUpLayerInterfaceFactory()
        l_list := CountedPickedUpLayerInterfaceFactoryPool.getInstance_0().getList_0()
        this.f_id := l_list.size_0()
        l_list.add_1(this)
        return this
    }
    getNextInstance_4(l_hashtable, l_x, l_y, l_z) {
        throw JR.throwable(Exception().jinit_Exception_1(CommonStrings.getInstance_0().f_NOT_IMPLEMENTED))
    }
    getTotal_0() {
        return JR.i32(-(1))
    }
    getId_0() {
        return this.f_id
    }
}


