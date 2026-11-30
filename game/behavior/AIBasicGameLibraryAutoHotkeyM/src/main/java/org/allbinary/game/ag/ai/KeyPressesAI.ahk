; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai

class KeyPressesAI extends BasicAI {
    f_on := false
    f_keys := JNull

    initFields_KeyPressesAI() {
        this.f_on := true
    }
    jinit_KeyPressesAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput) {
        this.jinit_BasicAI_2(l_ownerLayerInterface, l_gameInput)
        this.initFields_KeyPressesAI()
        this.f_keys := JR.newArray(l_hashtable.size_0(), JNull)
        l_objectArray := HashtableUtil.getInstance_0().getKeysAsArray_1(l_hashtable)
        l_size := l_objectArray.Length
        l_index := 0
        jforN71138 := true
        while ((jforN71138 ? (jforN71138 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            this.f_keys[l_index + 1] := l_hashtable.get_1(l_objectArray[l_index + 1])
        }
        return this
    }
    processAI_1(l_allBinaryLayerManager) {
        if (this.f_on) {
            l_index := 0
            jforN71422 := true
            while ((jforN71422 ? (jforN71422 := false, true) : (l_index++, true)) && ((l_index < this.f_keys.Length))) {
                super.processKeyAI_1(this.f_keys[l_index + 1].intValue_0())
            }
        }
    }
    toggle_0() {
        if (this.isOn_0()) {
            this.setOn_1(false)
        } else {
            this.setOn_1(true)
        }
    }
    disable_0() {
        this.setOn_1(false)
    }
    enable_0() {
        this.setOn_1(true)
    }
    setOn_1(l_on) {
        this.f_on := l_on
    }
    isOn_0() {
        return this.f_on
    }
}


