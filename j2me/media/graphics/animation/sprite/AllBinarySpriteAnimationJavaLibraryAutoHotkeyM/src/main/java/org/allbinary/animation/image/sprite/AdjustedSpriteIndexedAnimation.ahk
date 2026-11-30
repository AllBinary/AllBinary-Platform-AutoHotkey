; Generated Code Do Not Modify
; package org.allbinary.animation.image.sprite

class AdjustedSpriteIndexedAnimation extends SpriteIndexedAnimation {
    f_dx := 0
    f_dy := 0

    initFields_AdjustedSpriteIndexedAnimation() {
    }
    jinit_AdjustedSpriteIndexedAnimation_6(l_sprite, l_image, l_basicColorArray, l_dx, l_dy, l_animationBehavior) {
        this.jinit_SpriteIndexedAnimation_4(l_sprite, l_image, l_basicColorArray, l_animationBehavior)
        this.initFields_AdjustedSpriteIndexedAnimation()
        this.f_dx := l_dx
        this.f_dy := l_dy
        return this
    }
    paintFrame_4(l_graphics, l_frame, l_x, l_y) {
        this.setFrame_1(l_frame)
        this.f_sprite.setPosition_2(JR.i32(l_x + this.f_dx), JR.i32(l_y + this.f_dy))
        super.paint_1(l_graphics)
    }
    paintXY_3(l_g, l_x, l_y) {
        this.f_sprite.setPosition_2(JR.i32(l_x + this.f_dx), JR.i32(l_y + this.f_dy))
        super.paint_1(l_g)
    }
    paint_1(l_g) {
        this.f_sprite.setPosition_2(this.f_dx, this.f_dy)
        super.paint_1(l_g)
    }
}


