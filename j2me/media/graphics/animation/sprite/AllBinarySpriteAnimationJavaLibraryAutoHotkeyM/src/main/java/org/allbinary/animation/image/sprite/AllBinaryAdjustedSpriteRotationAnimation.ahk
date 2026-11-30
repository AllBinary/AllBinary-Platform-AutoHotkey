; Generated Code Do Not Modify
; package org.allbinary.animation.image.sprite

class AllBinaryAdjustedSpriteRotationAnimation extends AllBinarySpriteRotationAnimation {
    f_dx := 0
    f_dy := 0

    initFields_AllBinaryAdjustedSpriteRotationAnimation() {
    }
    jinit_AllBinaryAdjustedSpriteRotationAnimation_5(l_sprite, l_image, l_dx, l_dy, l_animationBehavior) {
        this.jinit_AllBinarySpriteRotationAnimation_3(l_sprite, l_image, l_animationBehavior)
        this.initFields_AllBinaryAdjustedSpriteRotationAnimation()
        this.f_dx := l_dx
        this.f_dy := l_dy
        return this
    }
    paintXY_3(l_g, l_x, l_y) {
        this.f_sprite.setPosition_2(JR.i32(l_x + this.f_dx), JR.i32(l_y + this.f_dy))
        this.paint_1(l_g)
    }
}


