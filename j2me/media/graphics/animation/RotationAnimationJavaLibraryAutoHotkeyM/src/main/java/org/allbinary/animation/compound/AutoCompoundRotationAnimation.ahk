; Generated Code Do Not Modify
; package org.allbinary.animation.compound

class AutoCompoundRotationAnimation extends RotationAnimation {
    static jinterfaces := " CompoundAnimationInterface "
    f_animationInterfaceArray := JNull

    initFields_AutoCompoundRotationAnimation() {
    }
    jinit_AutoCompoundRotationAnimation_2(l_animationInterfaceArray, l_animationBehavior) {
        this.jinit_RotationAnimation_3(AngleInfo.getInstance_1(AngleFactory.getInstance_0().f_QUARTER_TOTAL_ANGLE), CircularIndexUtil.createInstance_1(4), l_animationBehavior)
        this.initFields_AutoCompoundRotationAnimation()
        this.f_animationInterfaceArray := l_animationInterfaceArray
        this.f_circularIndexUtil := CircularIndexUtil.createInstance_1(this.f_animationInterfaceArray.Length)
        return this
    }
    setFrame_1(l_index) {
        this.f_animationInterfaceArray[this.f_circularIndexUtil.getIndex_0() + 1].setFrame_1(l_index)
    }
    getFrame_0() {
        return this.f_animationInterfaceArray[this.f_circularIndexUtil.getIndex_0() + 1].getFrame_0()
    }
    getAnimationSize_0() {
        return this.f_animationInterfaceArray[this.f_circularIndexUtil.getIndex_0() + 1].getAnimationSize_0()
    }
    getSize_0() {
        return this.f_animationInterfaceArray[this.f_circularIndexUtil.getIndex_0() + 1].getSize_0()
    }
    previousFrame_0() {
        this.f_circularIndexUtil.previous_0()
        this.f_animationInterfaceArray[this.f_circularIndexUtil.getIndex_0() + 1].previousFrame_0()
    }
    nextFrame_0() {
        this.f_circularIndexUtil.next_0()
        this.f_animationInterfaceArray[this.f_circularIndexUtil.getIndex_0() + 1].nextFrame_0()
    }
    previousRotation_0() {
        this.f_animationInterfaceArray[this.f_circularIndexUtil.getIndex_0() + 1].previousRotation_0()
    }
    nextRotation_0() {
        this.f_animationInterfaceArray[this.f_circularIndexUtil.getIndex_0() + 1].nextRotation_0()
    }
    setSequence_1(l_sequence) {
    }
    getSequence_0() {
        return PrimitiveIntUtil.getArrayInstance_0()
    }
    paintXY_3(l_graphics, l_x, l_y) {
        this.f_animationInterfaceArray[this.f_circularIndexUtil.getIndex_0() + 1].paintXY_3(l_graphics, l_x, l_y)
    }
    paintThreedXYZ_4(l_graphics, l_x, l_y, l_z) {
        this.f_animationInterfaceArray[this.f_circularIndexUtil.getIndex_0() + 1].paintThreedXYZ_4(l_graphics, l_x, l_y, l_z)
    }
    getCurrentAnimation_0() {
        return this.f_animationInterfaceArray[this.f_circularIndexUtil.getIndex_0() + 1]
    }
    nextAnimation_0() {
        l_frame := this.getFrame_0()
        this.f_circularIndexUtil.next_0()
        this.setFrame_1(l_frame)
    }
    previousAnimation_0() {
        l_frame := this.getFrame_0()
        this.f_circularIndexUtil.previous_0()
        this.setFrame_1(l_frame)
    }
    setAnimation_1(l_index) {
        l_frame := this.getFrame_0()
        this.f_circularIndexUtil.setIndex_1(l_index)
        this.setFrame_1(l_frame)
    }
    setFrameByDirection_1(l_direction) {
        this.f_animationInterfaceArray[this.f_circularIndexUtil.getIndex_0() + 1].setFrameByDirection_1(l_direction)
    }
    setFrameToAngle_1(l_angle) {
        this.f_animationInterfaceArray[this.f_circularIndexUtil.getIndex_0() + 1].setFrameToAngle_1(l_angle)
    }
    adjustFrameToAngle_1(l_newAngle) {
        this.adjustFrame_1(l_newAngle.getValue_0())
    }
    adjustFrame_1(l_angle) {
        this.f_animationInterfaceArray[this.f_circularIndexUtil.getIndex_0() + 1].adjustFrame_1(l_angle)
    }
    getAngleInfoP_0() {
        return this.f_animationInterfaceArray[this.f_circularIndexUtil.getIndex_0() + 1].getAngleInfoP_0()
    }
    getAnimationInterfaceArray_0() {
        return this.f_animationInterfaceArray
    }
    setAnimationInterfaceArray_1(l_animationInterfaceArray) {
        this.f_animationInterfaceArray := l_animationInterfaceArray
    }
    set_1(l_gl) {
        l_index := this.f_animationInterfaceArray.Length
        while ((((--l_index) >= 0))) {
            this.f_animationInterfaceArray[l_index + 1].set_1(l_gl)
        }
    }
}


