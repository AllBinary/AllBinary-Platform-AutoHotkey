; Generated Code Do Not Modify
; package org.allbinary.animation.image

class ImageArrayRotationAnimationInfo extends JObject {
    f_imageArray := JNull
    f_angleIncrement := 0
    f_totalAngle := 0
    f_dx := 0
    f_dy := 0

    initFields_ImageArrayRotationAnimationInfo() {
    }
    jinit_ImageArrayRotationAnimationInfo_5(l_imageArray, l_angleIncrement, l_totalAngle, l_dx, l_dy) {
        this.jinit_JObject_0()
        this.initFields_ImageArrayRotationAnimationInfo()
        this.f_imageArray := l_imageArray
        this.f_angleIncrement := l_angleIncrement
        this.f_totalAngle := l_totalAngle
        this.f_dx := l_dx
        this.f_dy := l_dy
        return this
    }
    setImageArray_1(l_imageArray) {
        this.f_imageArray := l_imageArray
    }
    getImageArray_0() {
        return this.f_imageArray
    }
    getAngleInfoP_0() {
        return AngleInfo.getInstance_1(JR.i16(this.f_angleIncrement))
    }
    setTotalAngle_1(l_totalAngle) {
        this.f_totalAngle := l_totalAngle
    }
    getTotalAngle_0() {
        return this.f_totalAngle
    }
    setDx_1(l_dx) {
        this.f_dx := l_dx
    }
    getDx_0() {
        return this.f_dx
    }
    setDy_1(l_dy) {
        this.f_dy := l_dy
    }
    getDy_0() {
        return this.f_dy
    }
}


