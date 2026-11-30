; Generated Code Do Not Modify
; package org.allbinary.input.automation.module

class ImageComparatorConstraints extends JObject {
    static jinterfaces := " ImageComparatorConstraintsInterface "
    f_logUtil := JNull
    f_avoidVector := JNull
    f_maxNonMatchingPixelDeltas := 0
    f_doImageComparisonEveryNthFrame := 0

    initFields_ImageComparatorConstraints() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_ImageComparatorConstraints_1(l_doImageComparisonEveryNthFrame) {
        this.jinit_JObject_0()
        this.initFields_ImageComparatorConstraints()
        this.f_doImageComparisonEveryNthFrame := l_doImageComparisonEveryNthFrame
        this.setAvoidVector_1(BasicArrayListD().jinit_BasicArrayListD_0())
        return this
    }
    getAvoidVector_0() {
        return this.f_avoidVector
    }
    isColorAllowed_3(l_frame, l_point, l_color) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    isCollisionWithAvoidRectangles_1_Rectangle(l_rectangle) {
        l_isCollsionWithAvoidRectangles := false
        l_avoidVector := this.getAvoidVector_0()
        l_size := l_avoidVector.size_0()
        l_index := 0
        jforN69186 := true
        while ((jforN69186 ? (jforN69186 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_avoidRectangle := l_avoidVector.get_1(l_index)
            if (RectangleCollisionUtil.isCollision_2(l_avoidRectangle, l_rectangle)) {
                l_isCollsionWithAvoidRectangles := true
            }
        }
        return l_isCollsionWithAvoidRectangles
    }
    isCollisionWithAvoidRectangles_1_GPoint(l_point) {
        l_isCollsionWithAvoidRectangles := false
        l_avoidVector := this.getAvoidVector_0()
        l_size := l_avoidVector.size_0()
        l_index := 0
        jforN69574 := true
        while ((jforN69574 ? (jforN69574 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_avoidRectangle := l_avoidVector.get_1(l_index)
            if (RectangleCollisionUtil.isCollision_2(l_avoidRectangle, l_point)) {
                l_isCollsionWithAvoidRectangles := true
                break
            }
        }
        return l_isCollsionWithAvoidRectangles
    }
    setAvoidVector_1(l_avoidVector) {
        this.f_avoidVector := l_avoidVector
    }
    getMaxNonMatchingPixelDeltas_0() {
        return this.f_maxNonMatchingPixelDeltas
    }
    setMaxNonMatchingPixelDeltas_1(l_maxNonMatchingPixelDeltas) {
        this.f_maxNonMatchingPixelDeltas := l_maxNonMatchingPixelDeltas
    }
    isFrameAllowed_1(l_frame) {
        l_remainder := (Mod((JR.i32(l_frame + 1)), this.f_doImageComparisonEveryNthFrame))
        this.f_logUtil.putF_3((((((" Frame: " . JR.str(l_frame)) . " remainder: ") . JR.str(l_remainder)) . " this.doImageComparisonEveryNthFrame: ") . JR.str(this.f_doImageComparisonEveryNthFrame)), this, "isCollisionWithAvoidRectangles")
        if ((l_remainder == 0)) {
            return true
        } else {
            return false
        }
    }
    isImageValid_1(l_bufferedImage) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    log_0() {
        l_avoidVector := this.getAvoidVector_0()
        l_size := l_avoidVector.size_0()
        l_index := 0
        jforN70453 := true
        while ((jforN70453 ? (jforN70453 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_avoidRectangle := l_avoidVector.get_1(l_index)
            this.f_logUtil.putF_3(("Avoid Rectangle: " . JR.str(l_avoidRectangle)), this, "log")
        }
    }
    isCollisionWithAvoidRectangles_1(a1) {
        if (JR.isA(a1, "Rectangle"))
            return this.isCollisionWithAvoidRectangles_1_Rectangle(a1)
        if (JR.isA(a1, "GPoint"))
            return this.isCollisionWithAvoidRectangles_1_GPoint(a1)
        return this.isCollisionWithAvoidRectangles_1_Rectangle(a1)
    }
}


