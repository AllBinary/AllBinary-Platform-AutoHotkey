; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.generic.constraints

class NoMotionRectangleConstraints extends MotionRectangleConstraints {

    initFields_NoMotionRectangleConstraints() {
    }
    jinit_NoMotionRectangleConstraints_0() {
        this.jinit_MotionRectangleConstraints_0()
        this.initFields_NoMotionRectangleConstraints()
        this.setMinDimension_1(Dimension().jinit_Dimension_2(0, 0))
        this.setMinArea_1(0)
        this.setMaxDimension_1(Dimension().jinit_Dimension_2(JInteger.f_MAX_VALUE, JInteger.f_MAX_VALUE))
        this.setMaxMotionRectangles_1(JInteger.f_MAX_VALUE)
        return this
    }
    isValid_3(l_frame, l_bufferedImage, l_rectangle) {
        return true
    }
}


