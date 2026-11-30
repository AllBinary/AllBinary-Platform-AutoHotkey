; Generated Code Do Not Modify
; package org.allbinary.animation

class NullRotationAnimation extends RotationAnimation {

    initFields_NullRotationAnimation() {
    }
    static createTotalAngle_3(l_angleInfo, l_totalAngle, l_animationBehavior) {
        return NullRotationAnimation().jinit_NullRotationAnimation_3(l_angleInfo, CircularIndexUtil.createInstance_1(JR.idiv(l_totalAngle, l_angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0())), l_animationBehavior)
    }
    static createQuarter_1(l_animationBehavior) {
        return NullRotationAnimation().jinit_NullRotationAnimation_3(AngleInfo.getInstance_1(AngleFactory.getInstance_0().f_QUARTER_TOTAL_ANGLE), CircularIndexUtil.createInstance_1(4), l_animationBehavior)
    }
    jinit_NullRotationAnimation_3(l_angleInfo, l_circularIndexUtil, l_animationBehavior) {
        this.jinit_RotationAnimation_3(l_angleInfo, l_circularIndexUtil, l_animationBehavior)
        this.initFields_NullRotationAnimation()
        return this
    }
    getAnimationSize_0() {
        return 0
    }
}


