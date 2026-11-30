; Generated Code Do Not Modify
; package org.allbinary.animation.image

class ImageArraySpecialAnimation extends ImageArrayAnimation {
    static jinterfaces := " SpecialAnimationInterface "
    f_timeDelayHelper := JNull
    f_loopCount := 0
    f_loopCountTotal := 0

    initFields_ImageArraySpecialAnimation() {
        this.f_timeDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(270)
        this.f_loopCount := 0
        this.f_loopCountTotal := 1
    }
    jinit_ImageArraySpecialAnimation_2(l_imageArray, l_animationBehavior) {
        this.jinit_ImageArrayAnimation_2(l_imageArray, l_animationBehavior)
        this.initFields_ImageArraySpecialAnimation()
        this.reset_0()
        return this
    }
    getLoopCount_0() {
        return this.f_loopCount
    }
    setLastFrame_0() {
        this.f_circularIndexUtil.setIndex_1(JR.i32(this.f_circularIndexUtil.getSize_0() - 1))
    }
    reset_0() {
        this.setFrame_1(JR.i32(this.getSize_0() - 1))
        this.f_loopCount := 0
    }
    nextFrame_0() {
        if ((this.getFrame_0() > 0)) {
            if (this.f_timeDelayHelper.isTime_1(GameTickTimeDelayHelperFactory.getInstance_0().f_startTime)) {
                this.previousFrame_0()
                if ((this.getFrame_0() == 0)) {
                    this.f_loopCount++
                }
            }
        }
    }
    isComplete_0() {
        if (((this.f_loopCount < this.f_loopCountTotal) || (this.getFrame_0() != 0))) {
            return false
        } else {
            return true
        }
    }
    paintXY_3(l_graphics, l_x, l_y) {
        l_x := JR.i32(DisplayInfoSingleton.getInstance_0().getLastHalfWidth_0() - ((this.getImage_1(this.f_circularIndexUtil.getIndex_0()).getWidth_0() >> ((1) & 31))))
        l_y := 5
        super.paintXY_3(l_graphics, l_x, l_y)
    }
}


