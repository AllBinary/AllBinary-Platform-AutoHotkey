; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class BasicTouchButtonsBuilder extends BaseTouchInput {
    f_logUtil := JNull

    initFields_BasicTouchButtonsBuilder() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_BasicTouchButtonsBuilder_0() {
        this.jinit_BaseTouchInput_0()
        this.initFields_BasicTouchButtonsBuilder()
        return this
    }
    getList_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
            l_list := BasicArrayListD().jinit_BasicArrayListD_0()
            l_commonButtons := CommonButtons.getInstance_0()
            l_touchButtonLocationHelper := TouchButtonLocationHelper().jinit_TouchButtonLocationHelper_0()
            l_basicTouchButtonCellPositionFactory := BasicTouchButtonCellPositionFactory().jinit_BasicTouchButtonCellPositionFactory_0()
            l_UP := TouchButton.createButton_6(BasicTouchInputFactory.getInstance_0().f_UP, TouchButtonUpResource.getInstance_0(), l_commonButtons.f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory.f_SECOND_FROM_BOTTOM_LEFT, l_touchButtonLocationHelper.getColumnsRemainderHalf_0(), l_touchButtonLocationHelper.getRowsRemainderHalf_0())
            l_DOWN := TouchButton.createButton_6(BasicTouchInputFactory.getInstance_0().f_DOWN, TouchButtonDownResource.getInstance_0(), l_commonButtons.f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory.f_BOTTOM_LEFT, l_touchButtonLocationHelper.getColumnsRemainderHalf_0(), l_touchButtonLocationHelper.getRowsRemainderHalf_0())
            l_LEFT := TouchButton.createButton_6(BasicTouchInputFactory.getInstance_0().f_SPECIAL_BUTTON_FOUR, TouchButtonTurnLeftResource.getInstance_0(), l_commonButtons.f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory.f_BOTTOM_SECOND_FROM_RIGHT, l_touchButtonLocationHelper.getColumnsRemainderHalf_0(), l_touchButtonLocationHelper.getRowsRemainderHalf_0())
            l_RIGHT := TouchButton.createButton_6(BasicTouchInputFactory.getInstance_0().f_SPECIAL_BUTTON_THREE, TouchButtonTurnRightResource.getInstance_0(), l_commonButtons.f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory.f_BOTTOM_RIGHT, l_touchButtonLocationHelper.getColumnsRemainderHalf_0(), l_touchButtonLocationHelper.getRowsRemainderHalf_0())
            l_list.add_1(l_UP)
            l_list.add_1(l_LEFT)
            l_list.add_1(l_RIGHT)
            l_list.add_1(l_DOWN)
            return l_list
        } catch Any as jcaughtN69242e {
            jcaughtN69242 := JR.caught(jcaughtN69242e)
            if (JR.instanceOf(jcaughtN69242, "Exception")) {
                l_e := jcaughtN69242
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_LIST, l_e)
            return BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
            } else {
                throw jcaughtN69242
            }
        }
    }
}


