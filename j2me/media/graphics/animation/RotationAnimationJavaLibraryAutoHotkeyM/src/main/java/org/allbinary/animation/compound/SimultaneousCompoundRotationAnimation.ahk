; Generated Code Do Not Modify
; package org.allbinary.animation.compound

class SimultaneousCompoundRotationAnimation extends RotationAnimation {
    f_animationInterfaceArray := JNull

    initFields_SimultaneousCompoundRotationAnimation() {
    }
    jinit_SimultaneousCompoundRotationAnimation_2(l_animationInterfaceArray, l_animationBehavior) {
        this.jinit_RotationAnimation_3(AngleInfo.getInstance_1(AngleFactory.getInstance_0().f_QUARTER_TOTAL_ANGLE), CircularIndexUtil.createInstance_1(4), l_animationBehavior)
        this.initFields_SimultaneousCompoundRotationAnimation()
        this.f_animationInterfaceArray := l_animationInterfaceArray
        return this
    }
    setFrame_1(l_frameIndex) {
        l_index := this.f_animationInterfaceArray.Length
        while ((((--l_index) >= 0))) {
            this.f_animationInterfaceArray[l_index + 1].setFrame_1(l_frameIndex)
        }
    }
    getFrame_0() {
        return this.f_animationInterfaceArray[1].getFrame_0()
    }
    getAnimationSize_0() {
        return this.f_animationInterfaceArray[1].getAnimationSize_0()
    }
    getSize_0() {
        return this.f_animationInterfaceArray[1].getSize_0()
    }
    previousFrame_0() {
        l_index := this.f_animationInterfaceArray.Length
        while ((((--l_index) >= 0))) {
            this.f_animationInterfaceArray[l_index + 1].previousFrame_0()
        }
    }
    nextFrame_0() {
        l_index := this.f_animationInterfaceArray.Length
        while ((((--l_index) >= 0))) {
            this.f_animationInterfaceArray[l_index + 1].nextFrame_0()
        }
    }
    previousRotation_0() {
        l_index := this.f_animationInterfaceArray.Length
        while ((((--l_index) >= 0))) {
            this.f_animationInterfaceArray[l_index + 1].previousRotation_0()
        }
    }
    nextRotation_0() {
        l_index := this.f_animationInterfaceArray.Length
        while ((((--l_index) >= 0))) {
            this.f_animationInterfaceArray[l_index + 1].nextRotation_0()
        }
    }
    setSequence_1(l_sequence) {
    }
    getSequence_0() {
        return PrimitiveIntUtil.getArrayInstance_0()
    }
    paintXY_3(l_graphics, l_x, l_y) {
        l_index := this.f_animationInterfaceArray.Length
        while ((((--l_index) >= 0))) {
            this.f_animationInterfaceArray[l_index + 1].paintXY_3(l_graphics, l_x, l_y)
        }
    }
    paintThreedXYZ_4(l_graphics, l_x, l_y, l_z) {
        l_index := this.f_animationInterfaceArray.Length
        while ((((--l_index) >= 0))) {
            this.f_animationInterfaceArray[l_index + 1].paintThreedXYZ_4(l_graphics, l_x, l_y, l_z)
        }
    }
    setFrameByDirection_1(l_direction) {
        l_index := this.f_animationInterfaceArray.Length
        while ((((--l_index) >= 0))) {
            this.f_animationInterfaceArray[l_index + 1].setFrameByDirection_1(l_direction)
        }
    }
    setFrameToAngle_1(l_angle) {
        l_index := this.f_animationInterfaceArray.Length
        while ((((--l_index) >= 0))) {
            this.f_animationInterfaceArray[l_index + 1].setFrameToAngle_1(l_angle)
        }
    }
    adjustFrameToAngle_1(l_newAngle) {
        this.adjustFrame_1(l_newAngle.getValue_0())
    }
    adjustFrame_1(l_angle) {
        l_index := this.f_animationInterfaceArray.Length
        while ((((--l_index) >= 0))) {
            this.f_animationInterfaceArray[l_index + 1].adjustFrame_1(l_angle)
        }
    }
    getAngleInfoP_0() {
        return this.f_animationInterfaceArray[1].getAngleInfoP_0()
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


