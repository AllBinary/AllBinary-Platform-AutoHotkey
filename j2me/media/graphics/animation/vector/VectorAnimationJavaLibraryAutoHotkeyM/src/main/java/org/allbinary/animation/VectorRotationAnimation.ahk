; Generated Code Do Not Modify
; package org.allbinary.animation

class VectorRotationAnimation extends VectorBaseRotationAnimation {

    initFields_VectorRotationAnimation() {
    }
    jinit_VectorRotationAnimation_3(l_currentPoints, l_basicColor, l_animationBehavior) {
        this.jinit_VectorBaseRotationAnimation_4(AngleInfo.getInstance_1(JR.i16((JR.idiv(AngleFactory.getInstance_0().f_TOTAL_ANGLE, l_currentPoints.Length)))), l_currentPoints, l_basicColor, l_animationBehavior)
        this.initFields_VectorRotationAnimation()
        this.f_angleInfo.adjustAngle_1(this.getFrame_0())
        return this
    }
    setFrameByDirection_1(l_direction) {
        l_angle := this.f_directionUtil.getFrameAngle_1(l_direction)
        this.adjustFrameToAngle_1(l_angle)
    }
    setFrameToAngle_1(l_angle) {
        this.adjustFrameToAngle_1(l_angle)
    }
    setFrame_1(l_index) {
        super.setFrame_1(l_index)
        this.f_angleInfo.adjustAngle_1(this.getFrame_0())
    }
    adjustFrame_1(l_newAngle) {
        this.setFrame_1(this.f_frameUtil.getFrameForAngle_2(l_newAngle, this.f_angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0()))
    }
    adjustFrameToAngle_1(l_newAngle) {
        this.adjustFrame_1(l_newAngle.getValue_0())
    }
}


