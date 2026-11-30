; Generated Code Do Not Modify
; package org.allbinary.animation.caption

class CaptionIndexedAnimation extends IndexedAnimation {
    f_animationInterface := JNull
    f_movieIndexedAnimationInterface := JNull
    f_captionDx := 0
    f_captionDy := 0
    f_dx := 0
    f_dy := 0
    f_time := 0
    f_END_EVENT := JNull
    f_timeDelayHelper := JNull
    f_player := JNull

    initFields_CaptionIndexedAnimation() {
    }
    jinit_CaptionIndexedAnimation_9(l_animationInterface, l_movieIndexedAnimationInterface, l_player, l_captionDx, l_captionDy, l_dx, l_dy, l_time, l_animationBehavior) {
        this.jinit_IndexedAnimation_1(l_animationBehavior)
        this.initFields_CaptionIndexedAnimation()
        this.f_animationInterface := l_animationInterface
        this.f_movieIndexedAnimationInterface := l_movieIndexedAnimationInterface
        this.f_captionDx := l_captionDx
        this.f_captionDy := l_captionDy
        this.f_dx := l_dx
        this.f_dy := l_dy
        this.f_time := l_time
        this.f_END_EVENT := AllBinaryEventObject().jinit_AllBinaryEventObject_1(this)
        l_timePerFrame := JR.idiv(this.f_time, this.getSize_0())
        this.f_timeDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(l_timePerFrame)
        this.f_player := l_player
        this.f_player.start_0()
        return this
    }
    nextFrame_0() {
        if (this.f_timeDelayHelper.isTime_1(GameTickTimeDelayHelperFactory.getInstance_0().f_startTime)) {
            this.f_movieIndexedAnimationInterface.nextFrame_0()
        }
        if (this.isLastFrame_0()) {
            AnimationEventHandler.getInstance_0().fireEvent_1(this.f_END_EVENT)
        }
    }
    isLastFrame_0() {
        if ((JR.eq(this.f_movieIndexedAnimationInterface.getFrame_0(), JR.i32(this.getSize_0() - 1)))) {
            return true
        } else {
            return false
        }
    }
    previousFrame_0() {
        this.f_movieIndexedAnimationInterface.previousFrame_0()
    }
    setFrame_1(l_index) {
        this.f_movieIndexedAnimationInterface.setFrame_1(l_index)
    }
    getFrame_0() {
        return this.f_movieIndexedAnimationInterface.getFrame_0()
    }
    getSize_0() {
        return this.f_movieIndexedAnimationInterface.getSize_0()
    }
    setSequence_1(l_sequence) {
    }
    getSequence_0() {
        return PrimitiveIntUtil.getArrayInstance_0()
    }
    paintXY_3(l_graphics, l_x, l_y) {
        this.f_animationInterface.paintXY_3(l_graphics, JR.i32(l_x + this.f_captionDx), JR.i32(l_y + this.f_captionDy))
        this.f_movieIndexedAnimationInterface.paintXY_3(l_graphics, JR.i32(JR.i32(l_x + this.f_captionDx) + this.f_dx), JR.i32(JR.i32(l_y + this.f_captionDy) + this.f_dy))
    }
    paintThreedXYZ_4(l_graphics, l_x, l_y, l_z) {
        this.f_animationInterface.paintThreedXYZ_4(l_graphics, JR.i32(l_x + this.f_captionDx), JR.i32(l_y + this.f_captionDy), l_z)
        this.f_movieIndexedAnimationInterface.paintThreedXYZ_4(l_graphics, JR.i32(JR.i32(l_x + this.f_captionDx) + this.f_dx), JR.i32(JR.i32(l_y + this.f_captionDy) + this.f_dy), l_z)
    }
}


