; Generated Code Do Not Modify
; package org.allbinary.animation

class RotationAnimation extends IndexedAnimation {
    static jinterfaces := " RotationAnimationInterface "
    f_frameUtil := JNull
    f_directionUtil := JNull
    f_angleInfo := JNull
    f_circularIndexUtil := JNull

    initFields_RotationAnimation() {
        this.f_frameUtil := FrameUtil.getInstance_0()
        this.f_directionUtil := DirectionUtil.getInstance_0()
    }
    jinit_RotationAnimation_3(l_angleInfo, l_circularIndexUtil, l_animationBehavior) {
        this.jinit_IndexedAnimation_1(l_animationBehavior)
        this.initFields_RotationAnimation()
        this.f_angleInfo := l_angleInfo
        this.f_circularIndexUtil := l_circularIndexUtil
        return this
    }
    nextRotationX_0() {
    }
    previousRotationX_0() {
    }
    nextRotation_0() {
        this.f_angleInfo.adjustAngle_1(this.f_circularIndexUtil.next_0())
    }
    previousRotation_0() {
        this.f_angleInfo.adjustAngle_1(this.f_circularIndexUtil.previous_0())
    }
    nextRotationZ_0() {
    }
    previousRotationZ_0() {
    }
    setFrame_1(l_index) {
        this.f_circularIndexUtil.setIndex_1(l_index)
        l_newFrame := this.f_circularIndexUtil.getIndex_0()
        this.f_angleInfo.adjustAngle_1(l_newFrame)
    }
    setFrameByDirection_1(l_direction) {
        l_angle := this.f_directionUtil.getFrameAngle_1(l_direction)
        this.adjustFrameToAngle_1(l_angle)
    }
    setFrameToAngle_1(l_angle) {
        this.adjustFrameToAngle_1(l_angle)
    }
    adjustFrameToAngle_1(l_angle) {
        this.adjustFrame_1(l_angle.getValue_0())
    }
    adjustFrame_1(l_angle) {
        this.setFrame_1(this.f_frameUtil.getFrameForAngle_2(l_angle, this.f_angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0()))
    }
    getFrame_0() {
        return this.f_circularIndexUtil.getIndex_0()
    }
    getSize_0() {
        return this.f_circularIndexUtil.getSize_0()
    }
    getAngleInfoP_0() {
        return this.f_angleInfo
    }
    toString_0() {
        return StringMaker().jinit_StringMaker_0().append_1(super.toString_0()).append_1("circularIndexUtil: ").append_1(this.f_circularIndexUtil.toString_0()).append_1("angleInfo: ").append_1(this.f_angleInfo.toString_0()).toString_0()
    }
}


