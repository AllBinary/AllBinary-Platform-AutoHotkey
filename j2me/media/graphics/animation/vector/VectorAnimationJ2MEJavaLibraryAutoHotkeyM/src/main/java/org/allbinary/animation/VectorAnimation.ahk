; Generated Code Do Not Modify
; package org.allbinary.animation

class VectorAnimation extends IndexedAnimation {
    static jinterfaces := " VectorAnimationInterface "
    f_currentPoints := JNull
    f_circularIndexUtil := JNull

    initFields_VectorAnimation() {
        this.f_currentPoints := NullUtil.getInstance_0().f_NULL_INT_ARRAY_ARRAY_ARRAY
        this.f_circularIndexUtil := CircularIndexUtil.createInstance_1(0)
    }
    static createVectorAnimation_3(l_currentPoints2, l_basicColor, l_animationBehavior) {
        l_currentPoints := JR.newArray3(1, l_currentPoints2.Length, 2, 0)
        l_size := l_currentPoints2.Length
        l_index := 0
        jforN69155 := true
        while ((jforN69155 ? (jforN69155 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_currentPoints[1][l_index + 1][1] := l_currentPoints2[l_index + 1][1]
            l_currentPoints[1][l_index + 1][2] := l_currentPoints2[l_index + 1][2]
        }
        return VectorAnimation().jinit_VectorAnimation_3(l_currentPoints, l_basicColor, l_animationBehavior)
    }
    jinit_VectorAnimation_3(l_currentPoints, l_basicColor, l_animationBehavior) {
        this.jinit_IndexedAnimation_1(l_animationBehavior)
        this.initFields_VectorAnimation()
        this.setPoints_1(l_currentPoints)
        this.setBasicColorP_1(l_basicColor)
        return this
    }
    setBasicColorP_1(l_basicColor) {
        l_changed := false
        if (((this.getBasicColorP_0() == JNull) || (this.getBasicColorP_0().intValue_0() != l_basicColor.intValue_0()))) {
            l_changed := true
        }
        super.setBasicColorP_1(l_basicColor)
        if (l_changed) {
            this.updateModifiers_0()
        }
    }
    changeBasicColor_1(l_basicColor) {
        l_changed := false
        if (((this.getChangeBasicColor_0() == JNull) || (this.getChangeBasicColor_0().intValue_0() != l_basicColor.intValue_0()))) {
            l_changed := true
        }
        super.changeBasicColor_1(l_basicColor)
        if (l_changed) {
            this.updateModifiers_0()
        }
    }
    setAlpha_1(l_alpha) {
        l_changed := false
        if ((!JR.eq(this.f_alphaP, l_alpha))) {
            l_changed := true
        }
        super.setAlpha_1(l_alpha)
        if (l_changed) {
            this.updateModifiers_0()
        }
    }
    setScale_2(l_scaleX, l_scaleY) {
    }
    setMaxScale_2(l_maxScaleX, l_maxScaleY) {
    }
    updateModifiers_0() {
    }
    getAnimationSize_0() {
        return this.getSize_0()
    }
    getSize_0() {
        return this.f_currentPoints.Length
    }
    setSequence_1(l_sequence) {
    }
    getSequence_0() {
        return PrimitiveIntUtil.getArrayInstance_0()
    }
    nextFrame_0() {
        this.f_circularIndexUtil.next_0()
    }
    previousFrame_0() {
        this.f_circularIndexUtil.previous_0()
    }
    paintVectors_3(l_graphics, l_x, l_y) {
        try {
            l_nextPointX := 0
            l_nextPointY := 0
            l_nextPoint := JNull
            l_point := JNull
            l_currentPointsFrame := this.f_currentPoints[this.f_circularIndexUtil.getIndex_0() + 1]
            l_size := l_currentPointsFrame.Length
            l_index := JR.i32(l_size - 2)
            while (((--l_index) >= 0)) {
                l_nextPoint := l_currentPointsFrame[l_index + 1]
                l_point := l_currentPointsFrame[JR.i32(l_index + 1) + 1]
                l_nextPointX := l_nextPoint[1]
                l_nextPointY := l_nextPoint[2]
                if ((l_nextPointX != 1000)) {
                    l_graphics.drawLine_4(JR.i32(l_point[1] + l_x), JR.i32(l_point[2] + l_y), JR.i32(l_nextPointX + l_x), JR.i32(l_nextPointY + l_y))
                } else {
                    l_index--
                }
            }
        } catch Any as jcaughtN71085e {
            jcaughtN71085 := JR.caught(jcaughtN71085e)
            if (JR.instanceOf(jcaughtN71085, "Exception")) {
                l_e := jcaughtN71085
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "paintVectors", l_e)
            } else {
                throw jcaughtN71085
            }
        }
    }
    paintXY_3(l_graphics, l_x, l_y) {
        this.f_basicSetColorUtil.setBasicColorP_2(l_graphics, this.f_basicColor)
        this.paintVectors_3(l_graphics, l_x, l_y)
    }
    getFrame_0() {
        return this.f_circularIndexUtil.getIndex_0()
    }
    setFrame_1(l_index) {
        this.f_circularIndexUtil.setIndex_1(l_index)
    }
    getPoints_1(l_frame) {
        return this.f_currentPoints[l_frame + 1]
    }
    setPoints_1(l_currentPoints) {
        this.f_currentPoints := l_currentPoints
        this.f_circularIndexUtil := CircularIndexUtil.createInstance_1(l_currentPoints.Length)
    }
    getBasicColorP_0() {
        return super.getBasicColorP_0()
    }
}


