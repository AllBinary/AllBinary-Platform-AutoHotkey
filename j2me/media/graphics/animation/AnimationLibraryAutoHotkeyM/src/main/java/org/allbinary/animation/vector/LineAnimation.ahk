; Generated Code Do Not Modify
; package org.allbinary.animation.vector

class LineAnimation extends Animation {
    static jinterfaces := " ColorCompositeInterface PositionInterface "
    f_newLine := JNull
    f_tempLine := JNull
    f_line := JNull

    initFields_LineAnimation() {
        this.f_newLine := JR.newArray2(2, 2, 0)
        this.f_tempLine := NullUtil.getInstance_0().f_NULL_INT_ARRAY_ARRAY
        this.f_line := JR.newArray2(2, 2, 0)
    }
    jinit_LineAnimation_1(l_basicColor) {
        this.jinit_Animation_0()
        this.initFields_LineAnimation()
        this.setBasicColorP_1(l_basicColor)
        return this
    }
    init_2(l_x, l_y) {
        this.f_newLine[1][1] := l_x
        this.f_newLine[1][2] := l_y
        this.f_newLine[2][1] := l_x
        this.f_newLine[2][2] := l_y
        this.f_tempLine := this.f_line
        this.f_line := this.f_newLine
        this.f_newLine := this.f_tempLine
    }
    setPosition_3(l_x, l_y, l_z) {
        this.f_newLine[1][1] := this.f_line[2][1]
        this.f_newLine[1][2] := this.f_line[2][2]
        this.f_newLine[2][1] := l_x
        this.f_newLine[2][2] := l_y
        this.f_tempLine := this.f_line
        this.f_line := this.f_newLine
        this.f_newLine := this.f_tempLine
    }
    paintXY_3(l_graphics, l_x, l_y) {
        l_currentLine := this.f_line
        this.f_basicSetColorUtil.setBasicColorP3_3(l_graphics, this.getBasicColorP_0(), this.getColor_0())
        l_graphics.drawLine_4(l_currentLine[1][1], l_currentLine[1][2], l_currentLine[2][1], l_currentLine[2][2])
    }
    nextFrame_0() {
    }
    getBasicColorP_0() {
        return super.getBasicColorP_0()
    }
    setBasicColorP_1(l_basicColor) {
        super.setBasicColorP_1(l_basicColor)
    }
}


