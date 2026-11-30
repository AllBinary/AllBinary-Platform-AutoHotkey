; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchButton extends Paintable {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_touchButtonInput := JNull
    f_animationInterface := JNull
    f_rawRectangle := JNull
    f_xBorder := 0
    f_yBorder := 0
    f_rectangle := JNull
    f_cellPosition := JNull
    f_animationX := 0
    f_animationY := 0

    initFields_TouchButton() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_rectangle := RectangleFactory.f_SINGLETON
    }
    jinit_TouchButton_6(l_touchButtonInput, l_animationInterface, l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder) {
        this.jinit_Paintable_0()
        this.initFields_TouchButton()
        this.f_touchButtonInput := l_touchButtonInput
        this.f_animationInterface := l_animationInterface
        this.f_rawRectangle := l_rawRectangle
        this.f_cellPosition := l_cellPosition
        this.f_xBorder := l_xBorder
        this.f_yBorder := l_yBorder
        this.updateRectangle_0()
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Created: ").append_1(this.toString_0()).toString_0(), this, this.f_commonStrings.f_CONSTRUCTOR)
        return this
    }
    paint_1(l_graphics) {
        this.f_animationInterface.paintXY_3(l_graphics, this.f_animationX, this.f_animationY)
    }
    updateRectangle_0() {
        try {
            l_x := JR.i32(this.f_rawRectangle.getWidth_0() * this.f_cellPosition.getColumn_0())
            l_y := JR.i32(this.f_rawRectangle.getHeight_0() * this.f_cellPosition.getRow_0())
            l_pointFactory := PointFactory.getInstance_0()
            this.f_rectangle := Rectangle().jinit_Rectangle_3(l_pointFactory.createXY_2(JR.i32(l_x + this.f_xBorder), JR.i32(l_y + this.f_yBorder)), this.f_rawRectangle.getWidth_0(), this.f_rawRectangle.getHeight_0())
            l_point := this.f_rectangle.getPoint_0()
            this.f_animationX := l_point.getX_0()
            this.f_animationY := l_point.getY_0()
        } catch Any as jcaughtN70697e {
            jcaughtN70697 := JR.caught(jcaughtN70697e)
            if (JR.instanceOf(jcaughtN70697, "Exception")) {
                l_e := jcaughtN70697
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "updateRectangle", l_e)
            } else {
                throw jcaughtN70697
            }
        }
    }
    getCellPositionP_0() {
        return this.f_cellPosition
    }
    getRectangleP_0() {
        return this.f_rectangle
    }
    getTouchButtonInput_0() {
        return this.f_touchButtonInput
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringUtil := StringUtil.getInstance_0()
        l_stringBuffer.append_1("TouchButton: ")
        l_stringBuffer.append_1(l_stringUtil.toString_1(this.f_rectangle))
        l_stringBuffer.append_1(" CellPosition: ")
        l_stringBuffer.append_1(l_stringUtil.toString_1(this.f_cellPosition))
        l_stringBuffer.append_1(" xBorder: ")
        l_stringBuffer.appendint_1(this.f_xBorder)
        l_stringBuffer.append_1(" yBorder: ")
        l_stringBuffer.appendint_1(this.f_yBorder)
        return l_stringBuffer.toString_0()
    }
}


