; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai.tactical

class BasicRandomAI extends BasicAI {
    f_i_random := 0
    f_inputProbability := JNull
    f_visitor := JNull
    f_keyArray := JNull
    f_myRandomFactory := JNull

    initFields_BasicRandomAI() {
        this.f_i_random := 0
        this.f_keyArray := [Canvas.f_UP, Canvas.f_DOWN, Canvas.f_LEFT, Canvas.f_RIGHT, Canvas.f_KEY_NUM1, Canvas.f_KEY_NUM7, Canvas.f_KEY_NUM9]
        this.f_myRandomFactory := MyRandomFactory.getInstance_0()
    }
    jinit_BasicRandomAI_4(l_ownerLayerInterface, l_gameInput, l_inputProbability, l_visitor) {
        this.jinit_BasicAI_2(l_ownerLayerInterface, l_gameInput)
        this.initFields_BasicRandomAI()
        this.f_inputProbability := l_inputProbability
        this.f_visitor := l_visitor
        return this
    }
    processAI_1(l_allBinaryLayerManager) {
        if (this.f_inputProbability.getTimeDelayHelper_0().isTime_1(GameTickTimeDelayHelperFactory.getInstance_0().f_startTime)) {
            this.f_i_random := this.f_myRandomFactory.getAbsoluteNextInt_1(this.f_inputProbability.getMax_0())
            l_repeat := false
            l_repeatLikelyhoodIntegerArray := this.f_inputProbability.getRepeatLikelyhoodIntegerArray_0()
            if (((this.getLastKey_0() != JR.i32(-(1))) && (l_repeatLikelyhoodIntegerArray[this.getLastKey_0() + 1].intValue_0() >= this.f_i_random))) {
                l_repeat := true
            }
            if ((!l_repeat)) {
                l_likelyhoodIntegerArray := this.f_inputProbability.getLikelyhoodIntegerArray_0()
                this.f_i_random := this.f_myRandomFactory.getAbsoluteNextInt_1(this.f_inputProbability.getMax_0())
                l_size := this.f_keyArray.Length
                l_likelyhoodIntegerKeyArray := JNull
                l_index := 0
                jforN78221 := true
                while ((jforN78221 ? (jforN78221 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                    l_key := this.f_keyArray[l_index + 1]
                    l_likelyhoodIntegerKeyArray := l_likelyhoodIntegerArray[l_key + 1]
                    if (((l_likelyhoodIntegerArray.Length >= l_key) && (l_likelyhoodIntegerKeyArray[1] != JNull))) {
                        if (((this.f_i_random >= l_likelyhoodIntegerKeyArray[1].intValue_0()) && (this.f_i_random < l_likelyhoodIntegerKeyArray[2].intValue_0()))) {
                            this.setLastKey_1(l_key)
                            break
                        }
                    }
                }
            }
            this.f_visitor.visit_1(this)
        }
    }
}


