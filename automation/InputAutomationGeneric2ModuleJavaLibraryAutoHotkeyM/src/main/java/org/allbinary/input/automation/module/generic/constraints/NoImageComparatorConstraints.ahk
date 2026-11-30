; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.generic.constraints

class NoImageComparatorConstraints extends ImageComparatorConstraints {

    initFields_NoImageComparatorConstraints() {
    }
    jinit_NoImageComparatorConstraints_0() {
        this.jinit_ImageComparatorConstraints_1(1)
        this.initFields_NoImageComparatorConstraints()
        this.setMaxNonMatchingPixelDeltas_1(JInteger.f_MAX_VALUE)
        return this
    }
    isColorAllowed_3(l_frame, l_point, l_color) {
        return true
    }
    isImageValid_1(l_bufferedImage) {
        return true
    }
}


