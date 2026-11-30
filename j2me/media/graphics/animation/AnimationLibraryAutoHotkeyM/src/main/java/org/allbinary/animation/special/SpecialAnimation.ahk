; Generated Code Do Not Modify
; package org.allbinary.animation.special

class SpecialAnimation extends IndexedAnimation {
    static jinterfaces := " SpecialAnimationInterface "
    static f_NULL_SPECIAL_ANIMATION := JNull

    static __New() {
        if (this.Prototype.__Class != "SpecialAnimation")
            return
        SpecialAnimation.f_NULL_SPECIAL_ANIMATION := SpecialAnimation().jinit_SpecialAnimation_1(IndexedAnimationBehavior().jinit_IndexedAnimationBehavior_2(1, 250))
    }

    initFields_SpecialAnimation() {
    }
    static getInstance_0() {
        return SpecialAnimation.f_NULL_SPECIAL_ANIMATION
    }
    jinit_SpecialAnimation_1(l_animationBehavior) {
        this.jinit_IndexedAnimation_1(l_animationBehavior)
        this.initFields_SpecialAnimation()
        return this
    }
    nextFrame_0() {
        l_indexedAnimationBehavior := (this.f_animationBehaviorP)
        l_indexedAnimationBehavior.f_loopIndex++
    }
    setLastFrame_0() {
    }
    isComplete_0() {
        return false
    }
    open_0() {
    }
    close_0() {
    }
    process_0() {
    }
}


