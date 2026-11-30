; Generated Code Do Not Modify
; package org.allbinary.animation

class IndexedAnimation extends Animation {
    static jinterfaces := " IndexedAnimationInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_animationBehaviorP := JNull

    initFields_IndexedAnimation() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_IndexedAnimation_1(l_animationBehavior) {
        this.jinit_Animation_0()
        this.initFields_IndexedAnimation()
        this.f_animationBehaviorP := l_animationBehavior
        return this
    }
    getAnimationBehavior_0() {
        return this.f_animationBehaviorP
    }
    reset_0() {
        this.f_animationBehaviorP.reset_0()
        this.setFrame_1(0)
    }
    setFrame_1(l_index) {
    }
    getFrame_0() {
        return 0
    }
    getAnimationSize_0() {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    getSize_0() {
        return 0
    }
    previousFrame_0() {
    }
    isLastFrame_0() {
        if ((this.getFrame_0() == JR.i32(this.getSize_0() - 1))) {
            return true
        } else {
            return false
        }
    }
    setSequence_1(l_sequence) {
    }
    getSequence_0() {
        return PrimitiveIntUtil.getArrayInstance_0()
    }
    setState_1(l_indexedAnimation) {
        this.setFrame_1(l_indexedAnimation.getFrame_0())
        this.setDx_1(l_indexedAnimation.getDx_0())
        this.setDy_1(l_indexedAnimation.getDy_0())
    }
    getWidth_0() {
        return 0
    }
    getHeight_0() {
        return 0
    }
}


