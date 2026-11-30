; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai

class InputProbability extends JObject {
    f_likelyhoodIntegerArray := JNull
    f_repeatLikelyhoodIntegerArray := JNull
    f_max := 0
    f_timeDelayHelper := JNull
    static f_INPUT_PROBABILITY := JNull

    static __New() {
        if (this.Prototype.__Class != "InputProbability")
            return
        InputProbability.f_INPUT_PROBABILITY := SmallIntegerSingletonFactory.getInstance_0().getAt_1(0)
    }

    initFields_InputProbability() {
    }
    jinit_InputProbability_4(l_likelyhoodIntegerArray, l_repeatLikelyhoodIntegerArray, l_max, l_timeDelayHelper) {
        this.jinit_JObject_0()
        this.initFields_InputProbability()
        this.f_likelyhoodIntegerArray := l_likelyhoodIntegerArray
        this.f_repeatLikelyhoodIntegerArray := l_repeatLikelyhoodIntegerArray
        this.f_max := l_max
        this.f_timeDelayHelper := l_timeDelayHelper
        return this
    }
    getLikelyhoodIntegerArray_0() {
        return this.f_likelyhoodIntegerArray
    }
    getRepeatLikelyhoodIntegerArray_0() {
        return this.f_repeatLikelyhoodIntegerArray
    }
    getMax_0() {
        return this.f_max
    }
    getTimeDelayHelper_0() {
        return this.f_timeDelayHelper
    }
    toHashtable_0() {
        l_hashtable := StdUtil.getInstance_0().createHashtable_0()
        l_hashtable.put_2(InputProbability.f_INPUT_PROBABILITY, this)
        return l_hashtable
    }
}


