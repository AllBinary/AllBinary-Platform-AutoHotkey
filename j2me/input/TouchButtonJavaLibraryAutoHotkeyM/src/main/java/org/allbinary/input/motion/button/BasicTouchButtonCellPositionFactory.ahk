; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class BasicTouchButtonCellPositionFactory extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_TOP_RIGHT := JNull
    f_TOP_LEFT := JNull
    f_SECOND_FROM_TOP_LEFT := JNull
    f_SECOND_FROM_TOP_RIGHT := JNull
    f_TOP_SECOND_FROM_LEFT := JNull
    f_TOP_SECOND_FROM_RIGHT := JNull
    f_BOTTOM_RIGHT := JNull
    f_BOTTOM_SECOND_FROM_RIGHT := JNull
    f_SECOND_FROM_BOTTOM_RIGHT := JNull
    f_THIRD_FROM_BOTTOM_RIGHT := JNull
    f_FOURTH_FROM_BOTTOM_RIGHT := JNull
    f_SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT := JNull
    f_SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT := JNull
    f_SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT := JNull
    f_BOTTOM_THIRD_FROM_RIGHT := JNull
    f_BOTTOM_FOURTH_FROM_RIGHT := JNull
    f_BOTTOM_SECOND_FROM_LEFT := JNull
    f_SECOND_FROM_BOTTOM_LEFT := JNull
    f_THIRD_FROM_BOTTOM_LEFT := JNull
    f_BOTTOM_LEFT := JNull
    f_SECOND_FROM_BOTTOM_SECOND_FROM_LEFT := JNull

    initFields_BasicTouchButtonCellPositionFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_BasicTouchButtonCellPositionFactory_0() {
        this.jinit_JObject_0()
        this.initFields_BasicTouchButtonCellPositionFactory()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        l_touchButtonLocationHelper := TouchButtonLocationHelper().jinit_TouchButtonLocationHelper_0()
        l_cellPositionFactory := CellPositionFactory.getInstance_0()
        l_cellPositionFactory.init_2(l_touchButtonLocationHelper.getTotalColumns_0(), l_touchButtonLocationHelper.getTotalRows_0())
        this.f_TOP_LEFT := l_cellPositionFactory.getInstanceColRow_2(0, 0)
        this.f_TOP_RIGHT := l_cellPositionFactory.getInstanceColRow_2(JR.i32(l_touchButtonLocationHelper.getTotalColumns_0() - 1), 0)
        this.f_BOTTOM_LEFT := l_cellPositionFactory.getInstanceColRow_2(0, JR.i32(l_touchButtonLocationHelper.getTotalRows_0() - 1))
        this.f_BOTTOM_RIGHT := l_cellPositionFactory.getInstanceColRow_2(JR.i32(l_touchButtonLocationHelper.getTotalColumns_0() - 1), JR.i32(l_touchButtonLocationHelper.getTotalRows_0() - 1))
        this.f_BOTTOM_SECOND_FROM_RIGHT := l_cellPositionFactory.getInstanceColRow_2(JR.i32(l_touchButtonLocationHelper.getTotalColumns_0() - 2), JR.i32(l_touchButtonLocationHelper.getTotalRows_0() - 1))
        this.f_SECOND_FROM_BOTTOM_RIGHT := l_cellPositionFactory.getInstanceColRow_2(JR.i32(l_touchButtonLocationHelper.getTotalColumns_0() - 1), JR.i32(l_touchButtonLocationHelper.getTotalRows_0() - 2))
        this.f_SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT := l_cellPositionFactory.getInstanceColRow_2(JR.i32(l_touchButtonLocationHelper.getTotalColumns_0() - 2), JR.i32(l_touchButtonLocationHelper.getTotalRows_0() - 2))
        this.f_BOTTOM_SECOND_FROM_LEFT := l_cellPositionFactory.getInstanceColRow_2(1, JR.i32(l_touchButtonLocationHelper.getTotalRows_0() - 1))
        this.f_SECOND_FROM_BOTTOM_LEFT := l_cellPositionFactory.getInstanceColRow_2(0, JR.i32(l_touchButtonLocationHelper.getTotalRows_0() - 2))
        this.f_SECOND_FROM_BOTTOM_SECOND_FROM_LEFT := l_cellPositionFactory.getInstanceColRow_2(1, JR.i32(l_touchButtonLocationHelper.getTotalRows_0() - 2))
        if ((l_touchButtonLocationHelper.getTotalRows_0() > 2)) {
            this.f_SECOND_FROM_TOP_LEFT := l_cellPositionFactory.getInstanceColRow_2(0, 1)
            this.f_SECOND_FROM_TOP_RIGHT := l_cellPositionFactory.getInstanceColRow_2(JR.i32(l_touchButtonLocationHelper.getTotalColumns_0() - 1), 1)
        } else {
            this.f_SECOND_FROM_TOP_LEFT := l_cellPositionFactory.f_NONE
            this.f_SECOND_FROM_TOP_RIGHT := l_cellPositionFactory.f_NONE
        }
        if ((l_touchButtonLocationHelper.getTotalRows_0() >= 4)) {
            this.f_THIRD_FROM_BOTTOM_RIGHT := l_cellPositionFactory.getInstanceColRow_2(JR.i32(l_touchButtonLocationHelper.getTotalColumns_0() - 1), JR.i32(l_touchButtonLocationHelper.getTotalRows_0() - 3))
            this.f_FOURTH_FROM_BOTTOM_RIGHT := l_cellPositionFactory.getInstanceColRow_2(JR.i32(l_touchButtonLocationHelper.getTotalColumns_0() - 1), JR.i32(l_touchButtonLocationHelper.getTotalRows_0() - 4))
            this.f_THIRD_FROM_BOTTOM_LEFT := l_cellPositionFactory.getInstanceColRow_2(0, JR.i32(l_touchButtonLocationHelper.getTotalRows_0() - 3))
        } else {
            this.f_THIRD_FROM_BOTTOM_RIGHT := l_cellPositionFactory.f_NONE
            this.f_FOURTH_FROM_BOTTOM_RIGHT := l_cellPositionFactory.f_NONE
            this.f_THIRD_FROM_BOTTOM_LEFT := l_cellPositionFactory.f_NONE
        }
        if ((l_touchButtonLocationHelper.getTotalColumns_0() >= 4)) {
            this.f_SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT := l_cellPositionFactory.getInstanceColRow_2(JR.i32(l_touchButtonLocationHelper.getTotalColumns_0() - 3), JR.i32(l_touchButtonLocationHelper.getTotalRows_0() - 2))
            this.f_SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT := l_cellPositionFactory.getInstanceColRow_2(JR.i32(l_touchButtonLocationHelper.getTotalColumns_0() - 4), JR.i32(l_touchButtonLocationHelper.getTotalRows_0() - 2))
            this.f_BOTTOM_THIRD_FROM_RIGHT := l_cellPositionFactory.getInstanceColRow_2(JR.i32(l_touchButtonLocationHelper.getTotalColumns_0() - 3), JR.i32(l_touchButtonLocationHelper.getTotalRows_0() - 1))
            this.f_BOTTOM_FOURTH_FROM_RIGHT := l_cellPositionFactory.getInstanceColRow_2(JR.i32(l_touchButtonLocationHelper.getTotalColumns_0() - 4), JR.i32(l_touchButtonLocationHelper.getTotalRows_0() - 1))
            this.f_TOP_SECOND_FROM_LEFT := l_cellPositionFactory.getInstanceColRow_2(1, 0)
            this.f_TOP_SECOND_FROM_RIGHT := l_cellPositionFactory.getInstanceColRow_2(JR.i32(l_touchButtonLocationHelper.getTotalColumns_0() - 2), 0)
        } else {
            this.f_SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT := l_cellPositionFactory.f_NONE
            this.f_SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT := l_cellPositionFactory.f_NONE
            this.f_BOTTOM_THIRD_FROM_RIGHT := l_cellPositionFactory.f_NONE
            this.f_BOTTOM_FOURTH_FROM_RIGHT := l_cellPositionFactory.f_NONE
            this.f_TOP_SECOND_FROM_LEFT := l_cellPositionFactory.f_NONE
            this.f_TOP_SECOND_FROM_RIGHT := l_cellPositionFactory.f_NONE
        }
        return this
    }
}


