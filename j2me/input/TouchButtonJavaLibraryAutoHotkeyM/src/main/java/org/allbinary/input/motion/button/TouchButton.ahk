; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchButton extends Paintable {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_touchButtonInput := JNull
    f_animationInterface := JNull
    f_hintAnimationInterface := JNull
    f_rawRectangle := JNull
    f_xBorder := 0
    f_yBorder := 0
    f_rectangleP := JNull
    f_cellPositionP := JNull
    f_animationX := 0
    f_animationY := 0
    f_hintAnimationY := 0

    initFields_TouchButton() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_rectangleP := RectangleFactory.f_SINGLETON
    }
    static createButton_6(l_touchButtonInput, l_touchButtonResource, l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder) {
        return TouchButton().jinit_TouchButton_7(l_touchButtonInput, FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(l_touchButtonResource.f_RESOURCE).getInstance_1(0), FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(l_touchButtonResource.f_HINT).getInstance_1(0), l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder)
    }
    jinit_TouchButton_7(l_touchButtonInput, l_animationInterface, l_hintAnimationInterface, l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder) {
        this.jinit_Paintable_0()
        this.initFields_TouchButton()
        this.f_touchButtonInput := l_touchButtonInput
        this.f_animationInterface := l_animationInterface
        this.f_hintAnimationInterface := l_hintAnimationInterface
        this.f_rawRectangle := l_rawRectangle
        this.f_cellPositionP := l_cellPosition
        this.f_xBorder := l_xBorder
        this.f_yBorder := l_yBorder
        this.updateRectangle_0()
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Created: ").append_1(this.toString_0()).toString_0(), this, this.f_commonStrings.f_CONSTRUCTOR)
        return this
    }
    paintHint_1(l_graphics) {
        this.f_hintAnimationInterface.paintXY_3(l_graphics, this.f_animationX, this.f_hintAnimationY)
    }
    paint_1(l_graphics) {
        this.f_animationInterface.paintXY_3(l_graphics, this.f_animationX, this.f_animationY)
    }
    updateRectangle_0() {
        try {
            l_pointFactory := PointFactory.getInstance_0()
            l_x := JR.i32(this.f_rawRectangle.getWidth_0() * this.f_cellPositionP.getColumn_0())
            l_y := JR.i32(this.f_rawRectangle.getHeight_0() * this.f_cellPositionP.getRow_0())
            this.f_rectangleP := Rectangle().jinit_Rectangle_3(l_pointFactory.createXY_2(JR.i32(l_x + this.f_xBorder), JR.i32(l_y + this.f_yBorder)), this.f_rawRectangle.getWidth_0(), this.f_rawRectangle.getHeight_0())
            l_point := this.f_rectangleP.getPoint_0()
            this.f_animationX := l_point.getX_0()
            this.f_animationY := l_point.getY_0()
            this.f_hintAnimationY := JR.i32(this.f_animationY - 32)
        } catch Any as jcaughtN71525e {
            jcaughtN71525 := JR.caught(jcaughtN71525e)
            if (JR.instanceOf(jcaughtN71525, "Exception")) {
                l_e := jcaughtN71525
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "updateRectangle", l_e)
            } else {
                throw jcaughtN71525
            }
        }
    }
    getCellPosition_0() {
        return this.f_cellPositionP
    }
    getRectangle_0() {
        return this.f_rectangleP
    }
    getTouchButtonInput_0() {
        return this.f_touchButtonInput
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringUtil := StringUtil.getInstance_0()
        l_stringBuffer.append_1("TouchButton: ")
        l_stringBuffer.append_1(l_stringUtil.toString_1(this.getRectangle_0()))
        l_stringBuffer.append_1(" CellPosition: ")
        l_stringBuffer.append_1(l_stringUtil.toString_1(this.f_cellPositionP))
        l_stringBuffer.append_1(" xBorder: ")
        l_stringBuffer.appendint_1(this.f_xBorder)
        l_stringBuffer.append_1(" yBorder: ")
        l_stringBuffer.appendint_1(this.f_yBorder)
        return l_stringBuffer.toString_0()
    }
}


