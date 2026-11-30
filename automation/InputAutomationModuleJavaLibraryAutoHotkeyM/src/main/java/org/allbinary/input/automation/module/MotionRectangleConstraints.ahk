; Generated Code Do Not Modify
; package org.allbinary.input.automation.module

class MotionRectangleConstraints extends JObject {
    static jinterfaces := " MotionRectangleConstraintsInterface "
    f_minDimension := JNull
    f_maxDimension := JNull
    f_maxMotionRectangles := 0
    f_minArea := 0

    initFields_MotionRectangleConstraints() {
    }
    jinit_MotionRectangleConstraints_0() {
        this.jinit_JObject_0()
        this.initFields_MotionRectangleConstraints()
        return this
    }
    getMinDimension_0() {
        return this.f_minDimension
    }
    getMaxDimension_0() {
        return this.f_maxDimension
    }
    isTooSmall_1(l_rectangle) {
        if (((l_rectangle.f_width < this.getMinDimension_0().f_width) || (l_rectangle.f_height < this.getMinDimension_0().f_height))) {
            return true
        } else {
            return false
        }
    }
    isAreaTooSmall_1(l_rectangle) {
        if ((JR.i32(l_rectangle.f_width * l_rectangle.f_height) < this.getMinArea_0())) {
            return true
        } else {
            return false
        }
    }
    isTooBig_1(l_rectangle) {
        if (((l_rectangle.f_width > this.getMaxDimension_0().f_width) || (l_rectangle.f_height > this.getMaxDimension_0().f_height))) {
            return true
        } else {
            return false
        }
    }
    isValid_3(l_frame, l_bufferedImage, l_rectangle) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    setMinDimension_1(l_minDimension) {
        this.f_minDimension := l_minDimension
    }
    setMaxDimension_1(l_maxDimension) {
        this.f_maxDimension := l_maxDimension
    }
    getMaxMotionRectangles_0() {
        return this.f_maxMotionRectangles
    }
    setMaxMotionRectangles_1(l_maxMotionRectangles) {
        this.f_maxMotionRectangles := l_maxMotionRectangles
    }
    getMinArea_0() {
        return this.f_minArea
    }
    setMinArea_1(l_minArea) {
        this.f_minArea := l_minArea
    }
}


