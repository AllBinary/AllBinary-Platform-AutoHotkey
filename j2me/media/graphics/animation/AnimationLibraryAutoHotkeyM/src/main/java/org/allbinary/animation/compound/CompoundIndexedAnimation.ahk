; Generated Code Do Not Modify
; package org.allbinary.animation.compound

class CompoundIndexedAnimation extends IndexedAnimation {
    static jinterfaces := " CompoundAnimationInterface "
    f_circularIndexUtil := JNull
    f_animationInterfaceArray := JNull

    initFields_CompoundIndexedAnimation() {
    }
    jinit_CompoundIndexedAnimation_2(l_animationInterfaceArray, l_animationBehavior) {
        this.jinit_IndexedAnimation_1(l_animationBehavior)
        this.initFields_CompoundIndexedAnimation()
        this.f_animationInterfaceArray := l_animationInterfaceArray
        this.f_circularIndexUtil := CircularIndexUtil.createInstance_1(this.f_animationInterfaceArray.Length)
        return this
    }
    setFrame_1(l_index) {
        l_indexedAnimation := this.f_animationInterfaceArray[this.f_circularIndexUtil.getIndex_0() + 1]
        l_indexedAnimation.setFrame_1(l_index)
    }
    getFrame_0() {
        l_indexedAnimation := this.f_animationInterfaceArray[this.f_circularIndexUtil.getIndex_0() + 1]
        return l_indexedAnimation.getFrame_0()
    }
    getSize_0() {
        l_indexedAnimation := this.f_animationInterfaceArray[this.f_circularIndexUtil.getIndex_0() + 1]
        return l_indexedAnimation.getSize_0()
    }
    previousFrame_0() {
        l_indexedAnimation := this.f_animationInterfaceArray[this.f_circularIndexUtil.getIndex_0() + 1]
        l_indexedAnimation.previousFrame_0()
    }
    setSequence_1(l_sequence) {
    }
    getSequence_0() {
        return PrimitiveIntUtil.getArrayInstance_0()
    }
    nextFrame_0() {
        this.f_animationInterfaceArray[this.f_circularIndexUtil.getIndex_0() + 1].nextFrame_0()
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


