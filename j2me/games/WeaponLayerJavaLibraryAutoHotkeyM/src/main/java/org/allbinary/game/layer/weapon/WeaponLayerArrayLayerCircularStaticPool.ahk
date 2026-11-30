; Generated Code Do Not Modify
; package org.allbinary.game.layer.weapon

class WeaponLayerArrayLayerCircularStaticPool extends JObject {
    f_MAX := 0
    f_circularIndexUtil := JNull
    f_WEAPONLAYER_ARRAY := JNull
    f_TWO_WEAPONLAYER_ARRAY := JNull
    f_THREE_WEAPONLAYER_ARRAY := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "WeaponLayerArrayLayerCircularStaticPool")
            return
        WeaponLayerArrayLayerCircularStaticPool.f_instance := WeaponLayerArrayLayerCircularStaticPool().jinit_WeaponLayerArrayLayerCircularStaticPool_0()
    }

    initFields_WeaponLayerArrayLayerCircularStaticPool() {
        this.f_MAX := 5
        this.f_circularIndexUtil := CircularIndexUtil.createInstance_1(this.f_MAX)
        this.f_WEAPONLAYER_ARRAY := JR.newArray(JR.i32(this.f_MAX * 2), JNull)
        this.f_TWO_WEAPONLAYER_ARRAY := JR.newArray(this.f_MAX, JNull)
        this.f_THREE_WEAPONLAYER_ARRAY := JR.newArray(this.f_MAX, JNull)
    }

    jinit_WeaponLayerArrayLayerCircularStaticPool_0() {
        this.jinit_JObject_0()
        this.initFields_WeaponLayerArrayLayerCircularStaticPool()
        return this
    }
    static getInstance_0() {
        return WeaponLayerArrayLayerCircularStaticPool.f_instance
    }
    init_0() {
        l_index := 0
        jforN72122 := true
        while ((jforN72122 ? (jforN72122 := false, true) : (l_index++, true)) && ((l_index < this.f_MAX))) {
            this.f_WEAPONLAYER_ARRAY[l_index + 1] := JR.newArray(1, JNull)
            this.f_TWO_WEAPONLAYER_ARRAY[l_index + 1] := JR.newArray(2, JNull)
            this.f_THREE_WEAPONLAYER_ARRAY[l_index + 1] := JR.newArray(3, JNull)
        }
        this.f_WEAPONLAYER_ARRAY := this.f_WEAPONLAYER_ARRAY
        this.f_TWO_WEAPONLAYER_ARRAY := this.f_TWO_WEAPONLAYER_ARRAY
        this.f_THREE_WEAPONLAYER_ARRAY := this.f_THREE_WEAPONLAYER_ARRAY
    }
    getWeaponLayerArrays_1(l_size) {
        if ((l_size == 1)) {
            return this.f_WEAPONLAYER_ARRAY
        } else if ((l_size == 2)) {
            return this.f_TWO_WEAPONLAYER_ARRAY
        } else if ((l_size == 3)) {
            return this.f_THREE_WEAPONLAYER_ARRAY
        }
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getInstanceArray_1(l_size) {
        l_weaponLayerArray := this.getWeaponLayerArrays_1(l_size)[this.f_circularIndexUtil.getIndex_0() + 1]
        this.f_circularIndexUtil.next_0()
        return l_weaponLayerArray
    }
}


