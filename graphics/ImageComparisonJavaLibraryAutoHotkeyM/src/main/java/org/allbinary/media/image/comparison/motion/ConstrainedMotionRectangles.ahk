; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison.motion

class ConstrainedMotionRectangles extends MotionRectangles {
    f_logUtil := JNull
    f_motionRectangleConstraintsInterface := JNull
    static f_NAME := "constrainedMotionRectangles_"

    initFields_ConstrainedMotionRectangles() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_ConstrainedMotionRectangles_2(l_motionRectangleConstraintsInterface, l_motionRectangles) {
        this.jinit_MotionRectangles_2(ConstrainedMotionRectangles.f_NAME, l_motionRectangles.getImageComparisonResult_0())
        this.initFields_ConstrainedMotionRectangles()
        this.setMotionRectangleConstraintsInterface_1(l_motionRectangleConstraintsInterface)
        return this
    }
    applyMotionRectangleConstraints_1(l_motionRectangles) {
        this.f_logUtil.putF_3(("Start - Size Before: " . JR.str(l_motionRectangles.getVector_0().size_0())), this, "applyMotionRectangleConstraints")
        l_bufferedImageArray := l_motionRectangles.getImageComparisonResult_0().getBufferedImages_0()
        l_bufferedImage := l_bufferedImageArray[2]
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_vector2 := l_motionRectangles.getVector_0()
        l_size := l_vector2.size_0()
        l_index := 0
        jforN69583 := true
        while ((jforN69583 ? (jforN69583 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_motionRectangle := l_vector2.get_1(l_index)
            l_rectangle := l_motionRectangle.getRectangle_0()
            l_isTooSmall := this.getMotionRectangleConstraintsInterface_0().isTooSmall_1(l_rectangle)
            if (l_isTooSmall) {
                continue
            }
            l_isAreaTooSmall := this.getMotionRectangleConstraintsInterface_0().isAreaTooSmall_1(l_rectangle)
            if (l_isAreaTooSmall) {
                continue
            }
            l_isTooBig := this.getMotionRectangleConstraintsInterface_0().isTooBig_1(l_rectangle)
            if (l_isTooBig) {
                continue
            }
            l_isValid := this.getMotionRectangleConstraintsInterface_0().isValid_3(this.getImageComparisonResult_0().getFrameTwo_0(), l_bufferedImage, l_motionRectangle.getRectangle_0())
            if ((!l_isValid)) {
                continue
            }
            if (((((!l_isTooSmall) && (!l_isAreaTooSmall)) && (!l_isTooBig)) && l_isValid)) {
                l_vector.add_1(l_motionRectangle)
            }
        }
        this.setVector_1(l_vector)
    }
    getMotionRectangleConstraintsInterface_0() {
        return this.f_motionRectangleConstraintsInterface
    }
    setMotionRectangleConstraintsInterface_1(l_motionRectangleConstraintsInterface) {
        this.f_motionRectangleConstraintsInterface := l_motionRectangleConstraintsInterface
    }
}


