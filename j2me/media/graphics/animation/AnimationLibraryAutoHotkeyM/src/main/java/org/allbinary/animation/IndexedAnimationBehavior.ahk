; Generated Code Do Not Modify
; package org.allbinary.animation

class IndexedAnimationBehavior extends AnimationBehavior {
    f_frameDelayTime := 0
    f_loopTotal := 0
    f_elapsedTime := 0
    f_loopIndex := 0

    initFields_IndexedAnimationBehavior() {
    }
    jinit_IndexedAnimationBehavior_2(l_loopTotal, l_frameDelayTime) {
        this.jinit_AnimationBehavior_0()
        this.initFields_IndexedAnimationBehavior()
        this.f_loopTotal := l_loopTotal
        this.f_frameDelayTime := l_frameDelayTime
        return this
    }
    reset_0() {
        this.f_loopIndex := 0
    }
}


