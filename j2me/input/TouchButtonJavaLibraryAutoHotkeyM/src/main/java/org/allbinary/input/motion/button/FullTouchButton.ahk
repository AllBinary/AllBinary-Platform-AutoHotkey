; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class FullTouchButton extends TouchButton {

    initFields_FullTouchButton() {
    }
    static createButton_6(l_touchButtonInput, l_touchButtonResource, l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder) {
        return FullTouchButton().jinit_FullTouchButton_7(l_touchButtonInput, FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(l_touchButtonResource.f_RESOURCE).getInstance_1(0), FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(l_touchButtonResource.f_HINT).getInstance_1(0), l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder)
    }
    jinit_FullTouchButton_7(l_touchButtonInput, l_animationInterface, l_hintAnimationInterface, l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder) {
        this.jinit_TouchButton_7(l_touchButtonInput, l_animationInterface, l_hintAnimationInterface, l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder)
        this.initFields_FullTouchButton()
        return this
    }
    updateRectangle_0() {
        try {
            l_pointFactory := PointFactory.getInstance_0()
            l_x := JR.i32(this.f_rawRectangle.getWidth_0() * this.f_cellPositionP.getColumn_0())
            l_y := JR.i32(this.f_rawRectangle.getHeight_0() * this.f_cellPositionP.getRow_0())
            this.f_rectangleP := Rectangle().jinit_Rectangle_3(l_pointFactory.createXY_2(l_x, l_y), (this.f_rawRectangle.getWidth_0() + ((2 * this.f_xBorder))), (this.f_rawRectangle.getHeight_0() + ((2 * this.f_yBorder))))
            l_point := this.f_rectangleP.getPoint_0()
            this.f_animationX := (l_point.getX_0() + this.f_xBorder)
            this.f_animationY := (l_point.getY_0() + this.f_yBorder)
            this.f_hintAnimationY := ((this.f_animationY - this.f_rectangleP.getHeight_0()) >> ((1) & 31))
        } catch Any as jcaughtN68786e {
            jcaughtN68786 := JR.caught(jcaughtN68786e)
            if (JR.instanceOf(jcaughtN68786, "Exception")) {
                l_e := jcaughtN68786
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "updateRectangle", l_e)
            } else {
                throw jcaughtN68786
            }
        }
    }
}


