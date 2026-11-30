; Generated Code Do Not Modify
; package org.allbinary.animation.compound

class SimultaneousCompoundIndexedAnimation extends IndexedAnimation {
    f_animationInterfaceArray := JNull

    initFields_SimultaneousCompoundIndexedAnimation() {
    }
    jinit_SimultaneousCompoundIndexedAnimation_2(l_animationInterfaceArray, l_animationBehavior) {
        this.jinit_IndexedAnimation_1(l_animationBehavior)
        this.initFields_SimultaneousCompoundIndexedAnimation()
        this.f_animationInterfaceArray := l_animationInterfaceArray
        return this
    }
    setFrame_1(l_frameIndex) {
        l_indexedAnimation := JNull
        l_index := this.f_animationInterfaceArray.Length
        while ((((--l_index) >= 0))) {
            l_indexedAnimation := this.f_animationInterfaceArray[l_index + 1]
            l_indexedAnimation.setFrame_1(l_frameIndex)
        }
    }
    getFrame_0() {
        l_indexedAnimation := this.f_animationInterfaceArray[1]
        return l_indexedAnimation.getFrame_0()
    }
    getSize_0() {
        l_indexedAnimation := this.f_animationInterfaceArray[1]
        return l_indexedAnimation.getSize_0()
    }
    previousFrame_0() {
        l_indexedAnimation := JNull
        l_index := this.f_animationInterfaceArray.Length
        while ((((--l_index) >= 0))) {
            l_indexedAnimation := this.f_animationInterfaceArray[l_index + 1]
            l_indexedAnimation.previousFrame_0()
        }
    }
    setSequence_1(l_sequence) {
    }
    getSequence_0() {
        return PrimitiveIntUtil.getArrayInstance_0()
    }
    nextFrame_0() {
        l_index := this.f_animationInterfaceArray.Length
        while ((((--l_index) >= 0))) {
            this.f_animationInterfaceArray[l_index + 1].nextFrame_0()
        }
    }
    paintXY_3(l_graphics, l_x, l_y) {
        l_size := this.f_animationInterfaceArray.Length
        l_index := 0
        jforN69139 := true
        while ((jforN69139 ? (jforN69139 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            this.f_animationInterfaceArray[l_index + 1].paintXY_3(l_graphics, l_x, l_y)
        }
    }
    paintThreedXYZ_4(l_graphics, l_x, l_y, l_z) {
        l_size := this.f_animationInterfaceArray.Length
        l_index := 0
        jforN69421 := true
        while ((jforN69421 ? (jforN69421 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            this.f_animationInterfaceArray[l_index + 1].paintThreedXYZ_4(l_graphics, l_x, l_y, l_z)
        }
    }
    getAnimationInterfaceArray_0() {
        return this.f_animationInterfaceArray
    }
    setAnimationInterfaceArray_1(l_animationInterfaceArray) {
        this.f_animationInterfaceArray := l_animationInterfaceArray
    }
}


