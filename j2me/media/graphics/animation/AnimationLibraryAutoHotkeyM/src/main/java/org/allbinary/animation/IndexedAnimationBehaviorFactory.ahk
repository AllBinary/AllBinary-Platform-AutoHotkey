; Generated Code Do Not Modify
; package org.allbinary.animation

class IndexedAnimationBehaviorFactory extends AnimationBehaviorFactory {
    f_frameDelayTime := 0
    f_loopTotal := 0

    initFields_IndexedAnimationBehaviorFactory() {
    }
    jinit_IndexedAnimationBehaviorFactory_2(l_loopTotal, l_frameDelayTime) {
        this.jinit_AnimationBehaviorFactory_0()
        this.initFields_IndexedAnimationBehaviorFactory()
        this.f_loopTotal := l_loopTotal
        this.f_frameDelayTime := l_frameDelayTime
        return this
    }
    getOrCreateInstance_0() {
        return IndexedAnimationBehavior().jinit_IndexedAnimationBehavior_2(this.f_loopTotal, this.f_frameDelayTime)
    }
}


