; Generated Code Do Not Modify
; package org.allbinary.animation.special

class TitleAnimation extends SpecialAnimation {
    f_systemWrapper := JNull
    f_deltaX := 0.0
    f_deltaY := 0.0
    f_deltaZ := 0.0
    f_basicColorArray := JNull
    f_dxArray := JNull
    f_dyArray := JNull
    f_widthP := 0
    f_animationInterfaceArray := JNull
    f_sizeP := 0
    f_y := 0
    f_lastFrameStartTime := 0
    f_displayInfoSingleton := JNull
    f_CLEAR_COLOR := JNull

    initFields_TitleAnimation() {
        this.f_systemWrapper := ABSystemWrapper.getInstance_0()
        this.f_displayInfoSingleton := DisplayInfoSingleton.getInstance_0()
        this.f_CLEAR_COLOR := BasicColorFactory.getInstance_0().f_CLEAR_COLOR
    }
    static createAnimation_6(l_animationInterfaceArray, l_basicColorArray, l_dxArray, l_dyArray, l_y, l_width) {
        return TitleAnimation().jinit_TitleAnimation_7(l_animationInterfaceArray, l_basicColorArray, l_dxArray, l_dyArray, l_y, l_width, IndexedAnimationBehavior().jinit_IndexedAnimationBehavior_2(1, 250))
    }
    jinit_TitleAnimation_7(l_animationInterfaceArray, l_basicColorArray, l_dxArray, l_dyArray, l_y, l_width, l_animationBehavior) {
        this.jinit_SpecialAnimation_1(l_animationBehavior)
        this.initFields_TitleAnimation()
        this.f_lastFrameStartTime := this.f_systemWrapper.currentTimeMillis_0()
        this.f_animationInterfaceArray := l_animationInterfaceArray
        this.f_sizeP := this.f_animationInterfaceArray.Length
        this.f_basicColorArray := l_basicColorArray
        this.f_dxArray := l_dxArray
        this.f_dyArray := l_dyArray
        this.f_y := l_y
        this.f_widthP := l_width
        this.reset_0()
        return this
    }
    nextFrame_0() {
        l_currentTime := this.f_systemWrapper.currentTimeMillis_0()
        l_totalTimeElapsed := (l_currentTime - this.f_lastFrameStartTime)
        l_indexedAnimationBehavior := this.getAnimationBehavior_0()
        if ((l_totalTimeElapsed > l_indexedAnimationBehavior.f_frameDelayTime)) {
            this.previousFrame_0()
            this.f_lastFrameStartTime := l_currentTime
        }
        if ((JR.eq(this.f_animationInterfaceArray[1].getFrame_0(), 0))) {
            l_indexedAnimationBehavior.f_loopIndex++
        }
    }
    isComplete_0() {
        l_indexedAnimationBehavior := this.getAnimationBehavior_0()
        if ((((l_indexedAnimationBehavior.f_loopTotal == JR.i32(-(1))) || (l_indexedAnimationBehavior.f_loopIndex < l_indexedAnimationBehavior.f_loopTotal)) || (this.getFrame_0() != 0))) {
            return false
        } else {
            return true
        }
    }
    setSequence_1(l_sequence) {
    }
    getSequence_0() {
        return PrimitiveIntUtil.getArrayInstance_0()
    }
    getSize_0() {
        return this.f_animationInterfaceArray[1].getSize_0()
    }
    getFrame_0() {
        return this.f_animationInterfaceArray[1].getFrame_0()
    }
    setFrame_1(l_frame) {
        l_index := 0
        jforN71375 := true
        while ((jforN71375 ? (jforN71375 := false, true) : (l_index++, true)) && ((l_index < this.f_sizeP))) {
            this.f_animationInterfaceArray[l_index + 1].setFrame_1(l_frame)
        }
    }
    setLastFrame_0() {
        this.setFrame_1(JR.i32(this.getSize_0() - 1))
    }
    reset_0() {
        this.setLastFrame_0()
        l_indexedAnimationBehavior := (this.getAnimationBehavior_0())
        l_indexedAnimationBehavior.reset_0()
    }
    previousFrame_0() {
        l_index := 0
        jforN71770 := true
        while ((jforN71770 ? (jforN71770 := false, true) : (l_index++, true)) && ((l_index < this.f_sizeP))) {
            this.f_animationInterfaceArray[l_index + 1].previousFrame_0()
        }
    }
    paintFrameXY_4(l_graphics, l_frame, l_x, l_y) {
        this.setFrame_1(l_frame)
        this.paintXY_3(l_graphics, l_x, l_y)
    }
    paintXY_3(l_graphics, l_ax, l_ay) {
        l_x := 0
        if ((this.f_widthP != JInteger.f_MIN_VALUE)) {
            l_x := (JR.idiv((JR.i32(this.f_displayInfoSingleton.getLastWidth_0() - this.f_widthP)), 2))
        }
        l_deltaX := 0
        l_deltaY := 0
        l_index := 0
        jforN72355 := true
        while ((jforN72355 ? (jforN72355 := false, true) : (l_index++, true)) && ((l_index < this.f_sizeP))) {
            l_deltaX := JR.i32(this.f_dxArray[l_index + 1] + l_x)
            l_deltaY := JR.i32(this.f_dyArray[l_index + 1] + this.f_y)
            if ((!JR.eq(this.f_basicColorArray[l_index + 1], this.f_CLEAR_COLOR))) {
                this.f_basicSetColorUtil.setBasicColorP_2(l_graphics, this.f_basicColorArray[l_index + 1])
            }
            this.f_animationInterfaceArray[l_index + 1].paintXY_3(l_graphics, l_deltaX, l_deltaY)
        }
    }
}


