; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai

class MultiKeyPressesAI extends KeyPressesAI {
    f_toggleTimeHelper := JNull
    f_gameTickTimeDelayHelper := JNull

    initFields_MultiKeyPressesAI() {
        this.f_toggleTimeHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(600)
        this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory.getInstance_0()
    }
    jinit_MultiKeyPressesAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput) {
        this.jinit_KeyPressesAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
        this.initFields_MultiKeyPressesAI()
        this.update_0()
        return this
    }
    processAI_1(l_allBinaryLayerManager) {
    }
    update_0() {
        l_gameInput := this.getGameInput_0()
        l_keys := this.f_keys
        l_size := l_keys.Length
        if (this.isOn_0()) {
            l_index := 0
            jforN71791 := true
            while ((jforN71791 ? (jforN71791 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_key := l_keys[l_index + 1].intValue_0()
                if ((l_key != JR.i32(-(1)))) {
                    l_gameInput.add_1(this.f_gameKeyEventFactory.getInstanceForKey_2(this, l_key))
                }
            }
        } else {
            l_index := 0
            jforN71570 := true
            while ((jforN71570 ? (jforN71570 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_key := l_keys[l_index + 1].intValue_0()
                if ((l_key != JR.i32(-(1)))) {
                    l_gameInput.addForRemoval_1(this.f_gameKeyEventFactory.getInstanceForKey_2(this, l_key))
                }
            }
        }
    }
    toggle_0() {
        if (this.f_toggleTimeHelper.isTime_1(this.f_gameTickTimeDelayHelper.f_startTime)) {
            super.toggle_0()
            this.update_0()
        }
    }
    disable_0() {
        if (this.f_toggleTimeHelper.isTime_1(this.f_gameTickTimeDelayHelper.f_startTime)) {
            super.disable_0()
            this.update_0()
        }
    }
    enable_0() {
        if (this.f_toggleTimeHelper.isTime_1(this.f_gameTickTimeDelayHelper.f_startTime)) {
            super.enable_0()
            this.update_0()
        }
    }
}


