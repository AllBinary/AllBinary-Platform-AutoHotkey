; Generated Code Do Not Modify
; package org.allbinary.animation.image

class ImageArrayAnimation extends IndexedAnimation {
    f_imageArray := JNull
    f_totalFrames := 0
    f_circularIndexUtil := JNull
    f_anchor := 0

    initFields_ImageArrayAnimation() {
        this.f_imageArray := NullImage.f_NULL_IMAGE_ARRAY
        this.f_circularIndexUtil := CircularIndexUtil.f_NULL_CIRCULAR_INDEX_UTIL
        this.f_anchor := Anchor.f_TOP_LEFT
    }
    jinit_ImageArrayAnimation_2(l_imageArray, l_animationBehavior) {
        this.jinit_IndexedAnimation_1(l_animationBehavior)
        this.initFields_ImageArrayAnimation()
        this.setImageArray_1(l_imageArray)
        return this
    }
    getAnimationSize_0() {
        return this.getSize_0()
    }
    nextFrame_0() {
        this.f_circularIndexUtil.next_0()
    }
    previousFrame_0() {
        this.f_circularIndexUtil.previous_0()
    }
    setFrame_1(l_index) {
        this.f_circularIndexUtil.setIndex_1(l_index)
    }
    getFrame_0() {
        return this.f_circularIndexUtil.getIndex_0()
    }
    getSize_0() {
        return this.f_totalFrames
    }
    setSequence_1(l_sequence) {
    }
    getSequence_0() {
        return PrimitiveIntUtil.getArrayInstance_0()
    }
    getImage_1(l_index) {
        return this.f_imageArray[l_index + 1]
    }
    getImageArray_0() {
        return this.f_imageArray
    }
    setImageArray_1(l_imageArray) {
        this.f_imageArray := l_imageArray
        this.f_totalFrames := l_imageArray.Length
        this.f_circularIndexUtil := CircularIndexUtil.createInstance_1(this.f_totalFrames)
    }
    paintXY_3(l_graphics, l_x, l_y) {
        l_graphics.drawImage_4(this.f_imageArray[this.f_circularIndexUtil.getIndex_0() + 1], l_x, l_y, this.f_anchor)
    }
}


