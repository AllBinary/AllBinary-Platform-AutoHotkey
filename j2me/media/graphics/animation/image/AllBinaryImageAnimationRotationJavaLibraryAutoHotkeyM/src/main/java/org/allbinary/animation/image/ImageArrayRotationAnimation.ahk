; Generated Code Do Not Modify
; package org.allbinary.animation.image

class ImageArrayRotationAnimation extends ImageArrayBaseRotationAnimation {
    f_expectedTotalFrames := 0

    initFields_ImageArrayRotationAnimation() {
    }
    static createAnimation_2(l_anyType, l_animationBehavior) {
        l_imageRotationAnimationInfo := l_anyType
        return ImageArrayRotationAnimation().jinit_ImageArrayRotationAnimation_4(l_imageRotationAnimationInfo.getImageArray_0(), l_imageRotationAnimationInfo.getAngleInfoP_0(), l_imageRotationAnimationInfo.getTotalAngle_0(), l_animationBehavior)
    }
    jinit_ImageArrayRotationAnimation_4(l_imageArray, l_angleInfo, l_totalAngle, l_animationBehavior) {
        this.jinit_ImageArrayBaseRotationAnimation_3(l_imageArray, l_angleInfo, l_animationBehavior)
        this.initFields_ImageArrayRotationAnimation()
        this.initImageArray_3(l_imageArray, l_angleInfo, l_totalAngle)
        return this
    }
    initImageArray_3(l_imageArray, l_angleInfo, l_totalAngle) {
        this.f_expectedTotalFrames := JR.idiv(l_totalAngle, this.f_angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0())
        this.f_angleInfo.adjustAngle_1(0)
        if ((this.f_expectedTotalFrames != this.getSize_0())) {
            throw JR.throwable(Exception().jinit_Exception_1("Wrong Number of Frames"))
        }
    }
    setImageArray_1(l_imageArray) {
        super.setImageArray_1(l_imageArray)
        this.f_angleInfo.adjustAngle_1(0)
    }
}


