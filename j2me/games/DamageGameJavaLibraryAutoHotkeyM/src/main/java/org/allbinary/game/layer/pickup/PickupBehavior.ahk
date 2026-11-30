; Generated Code Do Not Modify
; package org.allbinary.game.layer.pickup

class PickupBehavior extends JObject {
    static jinterfaces := " PickupBehaviorInterface "
    f_logUtil := JNull
    f_countedIndex := 0
    f_ownerLayerInterface := JNull
    static f_NULL_PICKUP_BEHAVIOR := JNull

    static __New() {
        if (this.Prototype.__Class != "PickupBehavior")
            return
        PickupBehavior.f_NULL_PICKUP_BEHAVIOR := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_PickupBehavior() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getNullInstance_0() {
        if ((JR.eq(PickupBehavior.f_NULL_PICKUP_BEHAVIOR, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            PickupBehavior.f_NULL_PICKUP_BEHAVIOR := PickupBehavior().jinit_PickupBehavior_2(CollidableCompositeLayer.getNullInstance_0(), 0)
        }
        return PickupBehavior.f_NULL_PICKUP_BEHAVIOR
    }
    jinit_PickupBehavior_2(l_ownerLayerInterface, l_countedIndex) {
        this.jinit_JObject_0()
        this.initFields_PickupBehavior()
        this.f_ownerLayerInterface := l_ownerLayerInterface
        this.f_countedIndex := l_countedIndex
        return this
    }
    doPickup_1(l_pickupProcessorInterface) {
        try {
            l_healthInterfaceCompositeInterface := this.f_ownerLayerInterface
            if (l_healthInterfaceCompositeInterface.getHealthInterface_0().isAlive_0()) {
                l_pickupProcessorInterface.process_1(this.f_ownerLayerInterface)
            }
        } catch Any as jcaughtN72898e {
            jcaughtN72898 := JR.caught(jcaughtN72898e)
            if (JR.instanceOf(jcaughtN72898, "Exception")) {
                l_e := jcaughtN72898
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "doPickup", l_e)
            } else {
                throw jcaughtN72898
            }
        }
    }
    doPickupLayer_1(l_pickupLayerInterface) {
        try {
            l_pickedUpLayerInterfaceFactoryInterface := l_pickupLayerInterface.getPickedUpLayerInterfaceFactoryInterface_0()
            l_pickedUpLayerType := l_pickedUpLayerInterfaceFactoryInterface.getPickedUpLayerType_0()
            l_pickedUpLayerTypeFactory := PickedUpLayerTypeFactory.getInstance_0()
            if (((((JR.eq(l_pickedUpLayerType, l_pickedUpLayerTypeFactory.f_BEAM)) || (JR.eq(l_pickedUpLayerType, l_pickedUpLayerTypeFactory.f_MINE))) || (JR.eq(l_pickedUpLayerType, l_pickedUpLayerTypeFactory.f_PROJECTILE))) || (JR.eq(l_pickedUpLayerType, l_pickedUpLayerTypeFactory.f_ENHANCEMENT)))) {
                this.add_1(l_pickedUpLayerInterfaceFactoryInterface)
            } else if ((JR.eq(l_pickedUpLayerInterfaceFactoryInterface.getPickedUpLayerType_0(), l_pickedUpLayerTypeFactory.f_PART))) {
                l_collidableDestroyableDamageableLayer := this.f_ownerLayerInterface
                l_collidableDestroyableDamageableLayer.addPart_1(l_pickedUpLayerInterfaceFactoryInterface)
            } else if ((JR.eq(l_pickedUpLayerType, l_pickedUpLayerTypeFactory.f_NONE))) {
            } else {
                l_pickupProcessorInterface := l_pickedUpLayerInterfaceFactoryInterface
                this.doPickup_1(l_pickupProcessorInterface)
            }
            l_pickupLayerInterface.setPickedUp_0()
        } catch Any as jcaughtN73249e {
            jcaughtN73249 := JR.caught(jcaughtN73249e)
            if (JR.instanceOf(jcaughtN73249, "Exception")) {
                l_e := jcaughtN73249
            l_commonStrings := CommonStrings.getInstance_0()
            PreLogUtil.putOE_4(l_commonStrings.f_EXCEPTION, this, "doPickup", l_e)
            } else {
                throw jcaughtN73249
            }
        }
    }
    add_1(l_countedPickedUpLayerInterfaceFactoryInterface) {
        l_partIndex := JR.i32(l_countedPickedUpLayerInterfaceFactoryInterface.getId_0() + this.f_countedIndex)
        this.addAt_2(l_countedPickedUpLayerInterfaceFactoryInterface, l_partIndex)
    }
    addAt_2(l_countedPickedUpLayerInterfaceFactoryInterface, l_partIndex) {
        l_collidableDestroyableDamageableLayer := this.f_ownerLayerInterface
        l_countedLayerInterfaceFactory := l_collidableDestroyableDamageableLayer.getPartInterfaceArray_0()[l_partIndex + 1]
        l_countedLayerInterfaceFactory.setTotal_1(JR.i32(l_countedLayerInterfaceFactory.getTotal_0() + l_countedPickedUpLayerInterfaceFactoryInterface.getTotal_0()))
    }
    getFirstAvailableCountedLayerInterfaceFactory_1(l_pickedUpLayerTypeArray) {
        l_collidableDestroyableDamageableLayer := this.f_ownerLayerInterface
        l_partInterfaceArray := l_collidableDestroyableDamageableLayer.getPartInterfaceArray_0()
        l_size := l_partInterfaceArray.Length
        l_nextCountedLayerInterfaceFactory := JNull
        l_countedPickedUpLayerInterfaceFactory := JNull
        l_index := this.f_countedIndex
        jforN74687 := true
        while ((jforN74687 ? (jforN74687 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_nextCountedLayerInterfaceFactory := l_collidableDestroyableDamageableLayer.getPartInterfaceArray_0()[l_index + 1]
            l_countedPickedUpLayerInterfaceFactory := l_nextCountedLayerInterfaceFactory.getCountedPickedUpLayerInterfaceFactory_0()
            l_index2 := l_pickedUpLayerTypeArray.Length
            while ((((--l_index2) >= 0))) {
                if ((JR.eq(l_countedPickedUpLayerInterfaceFactory.getPickedUpLayerType_0(), l_pickedUpLayerTypeArray[l_index2 + 1]))) {
                    if ((l_nextCountedLayerInterfaceFactory.getTotal_0() > 0)) {
                        return l_nextCountedLayerInterfaceFactory
                    }
                }
            }
        }
        return CountedLayerInterfaceFactoryPart.f_NULL_COUNTED_LAYER_INTERFACE_FACTORY
    }
    getCountedLayerInterfaceFactoryForSlot_1(l_slotIndex) {
        l_currentSlot := 0
        l_collidableDestroyableDamageableLayer := this.f_ownerLayerInterface
        l_partInterfaceArray := l_collidableDestroyableDamageableLayer.getPartInterfaceArray_0()
        l_size := l_partInterfaceArray.Length
        l_nextCountedLayerInterfaceFactory := JNull
        l_index := this.f_countedIndex
        jforN75321 := true
        while ((jforN75321 ? (jforN75321 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_nextCountedLayerInterfaceFactory := l_collidableDestroyableDamageableLayer.getPartInterfaceArray_0()[l_index + 1]
            if ((l_nextCountedLayerInterfaceFactory.getTotal_0() > 0)) {
                if ((l_currentSlot == l_slotIndex)) {
                    return l_nextCountedLayerInterfaceFactory
                } else {
                    l_currentSlot++
                }
            }
        }
        return CountedLayerInterfaceFactoryPart.f_NULL_COUNTED_LAYER_INTERFACE_FACTORY
    }
    getCountedIndex_0() {
        return this.f_countedIndex
    }
}


