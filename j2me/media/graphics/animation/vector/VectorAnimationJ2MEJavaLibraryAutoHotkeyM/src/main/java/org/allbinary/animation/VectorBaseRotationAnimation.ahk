; Generated Code Do Not Modify
; package org.allbinary.animation

class VectorBaseRotationAnimation extends RotationAnimation {
    static jinterfaces := " VectorAnimationInterface "
    f_currentPoints := JNull

    initFields_VectorBaseRotationAnimation() {
        this.f_currentPoints := NullUtil.getInstance_0().f_NULL_INT_ARRAY_ARRAY_ARRAY
    }
    jinit_VectorBaseRotationAnimation_4(l_angleInfo, l_currentPoints, l_basicColor, l_animationBehavior) {
        this.jinit_RotationAnimation_3(l_angleInfo, CircularIndexUtil.createInstance_1(JR.idiv(360, l_angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0())), l_animationBehavior)
        this.initFields_VectorBaseRotationAnimation()
        this.setPoints_1(l_currentPoints)
        this.setBasicColorP_1(l_basicColor)
        return this
    }
    getAnimationSize_0() {
        return this.getSize_0()
    }
    getFrame_0() {
        return this.f_circularIndexUtil.getIndex_0()
    }
    setFrame_1(l_index) {
        this.f_circularIndexUtil.setIndex_1(l_index)
    }
    nextFrame_0() {
        this.f_circularIndexUtil.next_0()
    }
    previousFrame_0() {
        this.f_circularIndexUtil.previous_0()
    }
    getSize_0() {
        return this.f_currentPoints.Length
    }
    setSequence_1(l_sequence) {
    }
    getSequence_0() {
        return PrimitiveIntUtil.getArrayInstance_0()
    }
    paintXY_3(l_graphics, l_x, l_y) {
        this.f_basicSetColorUtil.setBasicColorP_2(l_graphics, this.f_basicColor)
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
        } catch Any as jcaughtN69619e {
            jcaughtN69619 := JR.caught(jcaughtN69619e)
            if (JR.instanceOf(jcaughtN69619, "Exception")) {
                l_e := jcaughtN69619
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "paintVectors", l_e)
            } else {
                throw jcaughtN69619
            }
        }
    }
    getPoints_1(l_frame) {
        return this.f_currentPoints[l_frame + 1]
    }
    setPoints_1(l_currentPoints) {
        this.f_currentPoints := l_currentPoints
        this.f_circularIndexUtil := CircularIndexUtil.createInstance_1(this.f_currentPoints.Length)
    }
    getBasicColorP_0() {
        return super.getBasicColorP_0()
    }
    setBasicColorP_1(l_basicColor) {
        super.setBasicColorP_1(l_basicColor)
    }
}


