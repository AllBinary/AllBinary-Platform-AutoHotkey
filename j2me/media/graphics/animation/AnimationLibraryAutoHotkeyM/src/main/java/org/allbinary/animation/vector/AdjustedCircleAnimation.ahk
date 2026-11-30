; Generated Code Do Not Modify
; package org.allbinary.animation.vector

class AdjustedCircleAnimation extends CircleAnimation {
    f_xAdjustment := 0
    f_yAdjustment := 0

    initFields_AdjustedCircleAnimation() {
    }
    static createAnimation_5(l_width, l_height, l_xAdjustment, l_yAdjustment, l_basicColor) {
        l_adjustedCircleAnimation := AdjustedCircleAnimation().jinit_AdjustedCircleAnimation_3(l_width, l_height, l_basicColor)
        l_adjustedCircleAnimation.initXY_2(l_xAdjustment, l_yAdjustment)
        return l_adjustedCircleAnimation
    }
    static createW_4(l_width, l_height, l_innerWidth, l_basicColor) {
        l_adjustedCircleAnimation := AdjustedCircleAnimation().jinit_AdjustedCircleAnimation_3(l_width, l_height, l_basicColor)
        l_adjustedCircleAnimation.init_1(l_innerWidth)
        return l_adjustedCircleAnimation
    }
    jinit_AdjustedCircleAnimation_3(l_width, l_height, l_basicColor) {
        this.jinit_CircleAnimation_3(l_width, l_height, l_basicColor)
        this.initFields_AdjustedCircleAnimation()
        return this
    }
    initXY_2(l_xAdjustment, l_yAdjustment) {
        this.f_xAdjustment := l_xAdjustment
        this.f_yAdjustment := l_yAdjustment
    }
    init_1(l_innerWidth) {
        if (AndroidUtil.isAndroid_0()) {
            l_widthPortion := (JR.idiv((JR.i32((JR.idiv(l_innerWidth, 3)) * 10)), 7))
            this.f_xAdjustment := (-(((((this.f_width >> ((1) & 31))) - l_widthPortion))))
            this.f_yAdjustment := this.f_xAdjustment
        } else {
            this.f_xAdjustment := (-(((((this.f_width >> ((1) & 31))) - l_innerWidth))))
            this.f_yAdjustment := this.f_xAdjustment
        }
    }
    paintXY_3(l_graphics, l_x, l_y) {
        this.f_basicSetColorUtil.setBasicColorP3_3(l_graphics, this.getBasicColorP_0(), this.getColor_0())
        l_graphics.drawArc_6(JR.i32(l_x + this.f_xAdjustment), JR.i32(l_y + this.f_yAdjustment), this.f_width, this.f_height, 0, this.f_TOTAL_ANGLE)
    }
}


