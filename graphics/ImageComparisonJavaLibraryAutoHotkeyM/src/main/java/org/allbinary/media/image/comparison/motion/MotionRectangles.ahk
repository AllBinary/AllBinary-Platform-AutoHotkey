; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison.motion

class MotionRectangles extends JObject {
    f_name := JNull
    f_rectangleVector := JNull
    f_imageComparisonResult := JNull
    f_MAX_PIXEL_DISTANCE_THRESHOLD := 0

    initFields_MotionRectangles() {
        this.f_MAX_PIXEL_DISTANCE_THRESHOLD := 2
    }
    jinit_MotionRectangles_2(l_name, l_imageComparisonResult) {
        this.jinit_JObject_0()
        this.initFields_MotionRectangles()
        this.f_name := l_name
        this.setImageComparisonResult_1(l_imageComparisonResult)
        this.setVector_1(BasicArrayListD().jinit_BasicArrayListD_0())
        return this
    }
    getVector_0() {
        return this.f_rectangleVector
    }
    setVector_1(l_rectangleVector) {
        this.f_rectangleVector := l_rectangleVector
    }
    getName_0() {
        return this.f_name
    }
    getImageComparisonResult_0() {
        return this.f_imageComparisonResult
    }
    setImageComparisonResult_1(l_imageComparisonResult) {
        this.f_imageComparisonResult := l_imageComparisonResult
    }
}


