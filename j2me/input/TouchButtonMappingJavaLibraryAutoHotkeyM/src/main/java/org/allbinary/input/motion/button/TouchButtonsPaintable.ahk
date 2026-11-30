; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchButtonsPaintable extends Paintable {
    f_foregroundBasicColor := JNull
    f_foregroundColor := 0
    f_basicSetColorUtil := JNull
    f_touchButtonFactory := JNull

    initFields_TouchButtonsPaintable() {
        this.f_basicSetColorUtil := BasicColorSetUtil.getInstance_0()
        this.f_touchButtonFactory := TouchButtonFactory.getInstance_0()
    }
    jinit_TouchButtonsPaintable_1(l_basicColor) {
        this.jinit_Paintable_0()
        this.initFields_TouchButtonsPaintable()
        this.f_foregroundBasicColor := l_basicColor
        this.f_foregroundColor := l_basicColor.intValue_0()
        return this
    }
    paint_1(l_graphics) {
        l_list := this.f_touchButtonFactory.getList_0()
        this.f_basicSetColorUtil.setBasicColorP3_3(l_graphics, this.f_foregroundBasicColor, this.f_foregroundColor)
        l_touchButton := JNull
        l_index := l_list.size_0()
        while ((((--l_index) >= 0))) {
            l_touchButton := l_list.f_objectArray[l_index + 1]
            l_touchButton.paint_1(l_graphics)
        }
        l_index := l_list.size_0()
        while ((((--l_index) >= 0))) {
            l_touchButton := l_list.f_objectArray[l_index + 1]
            l_touchButton.paintHint_1(l_graphics)
        }
    }
}


