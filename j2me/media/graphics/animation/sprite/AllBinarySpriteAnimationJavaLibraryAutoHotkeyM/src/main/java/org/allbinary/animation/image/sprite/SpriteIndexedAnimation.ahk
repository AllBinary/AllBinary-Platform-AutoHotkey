; Generated Code Do Not Modify
; package org.allbinary.animation.image.sprite

class SpriteIndexedAnimation extends IndexedAnimation {
    static jinterfaces := " ColorCompositeInterface "
    f_sprite := JNull
    f_image := JNull
    f_basicColorArray := JNull

    initFields_SpriteIndexedAnimation() {
    }
    jinit_SpriteIndexedAnimation_4(l_sprite, l_image, l_basicColorArray, l_animationBehavior) {
        this.jinit_IndexedAnimation_1(l_animationBehavior)
        this.initFields_SpriteIndexedAnimation()
        this.f_sprite := l_sprite
        this.f_image := l_image
        this.f_basicColorArray := l_basicColorArray
        if (((this.f_basicColorArray.Length != 0) && (this.getSize_0() != this.f_basicColorArray.Length))) {
            throw JR.throwable(Exception().jinit_Exception_1(StringMaker().jinit_StringMaker_0().append_1(CommonLabels.getInstance_0().f_TOTAL_LABEL).appendint_1(this.getSize_0()).append_1("!=").appendint_1(this.f_basicColorArray.Length).toString_0()))
        }
        return this
    }
    getAnimationSize_0() {
        return this.getSize_0()
    }
    setBasicColorP_1(l_basicColor) {
        l_index := 0
        jforN73768 := true
        while ((jforN73768 ? (jforN73768 := false, true) : (l_index++, true)) && ((l_index < this.f_basicColorArray.Length))) {
            if ((JR.eq(l_basicColor, this.f_basicColorArray[l_index + 1]))) {
                this.setFrame_1(l_index)
                break
            }
        }
    }
    getBasicColorP_0() {
        if ((this.f_basicColorArray.Length < this.getFrame_0())) {
            return this.f_basicColorArray[this.getFrame_0() + 1]
        } else {
            return BasicColorFactory.getInstance_0().f_WHITE
        }
    }
    paintFrame_4(l_graphics, l_frame, l_x, l_y) {
        this.setFrame_1(l_frame)
        this.f_sprite.setPosition_2(l_x, l_y)
        this.f_sprite.paint_1(l_graphics)
    }
    paintXY_3(l_graphics, l_x, l_y) {
        this.f_sprite.setPosition_2(l_x, l_y)
        this.f_sprite.paint_1(l_graphics)
    }
    paint_1(l_graphics) {
        this.f_sprite.paint_1(l_graphics)
    }
    nextFrame_0() {
        this.f_sprite.nextFrame_0()
    }
    previousFrame_0() {
        this.f_sprite.prevFrame_0()
    }
    getSize_0() {
        return this.f_sprite.getRawFrameCount_0()
    }
    setFrame_1(l_frame) {
        this.f_sprite.setFrame_1(l_frame)
    }
    getFrame_0() {
        return this.f_sprite.getFrame_0()
    }
    isLastFrame_0() {
        if ((JR.eq(this.f_sprite.getFrame_0(), JR.i32(this.getSize_0() - 1)))) {
            return true
        } else {
            return false
        }
    }
    getLastFrame_0() {
        return this.getSize_0()
    }
    setSequence_1(l_sequence) {
    }
    getSequence_0() {
        return PrimitiveIntUtil.getArrayInstance_0()
    }
    close_0() {
    }
    finalize_0() {
    }
}


