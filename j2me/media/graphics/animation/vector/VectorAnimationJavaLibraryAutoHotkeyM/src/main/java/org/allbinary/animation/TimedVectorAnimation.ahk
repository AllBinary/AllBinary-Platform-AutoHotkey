; Generated Code Do Not Modify
; package org.allbinary.animation

class TimedVectorAnimation extends VectorAnimation {
    f_timeElapsedHelper := JNull

    initFields_TimedVectorAnimation() {
        this.f_timeElapsedHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(200)
    }
    jinit_TimedVectorAnimation_3(l_currentPoints, l_basicColor, l_animationBehavior) {
        this.jinit_VectorAnimation_3(l_currentPoints, l_basicColor, l_animationBehavior)
        this.initFields_TimedVectorAnimation()
        return this
    }
    nextFrame_0() {
        if (this.f_timeElapsedHelper.isTime_1(GameTickTimeDelayHelperFactory.getInstance_0().f_startTime)) {
            super.nextFrame_0()
        }
    }
}


