; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class PreGameScrollSelectionTouchButtonsBuilder extends BaseTouchInput {
    f_logUtil := JNull

    initFields_PreGameScrollSelectionTouchButtonsBuilder() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_PreGameScrollSelectionTouchButtonsBuilder_0() {
        this.jinit_BaseTouchInput_0()
        this.initFields_PreGameScrollSelectionTouchButtonsBuilder()
        return this
    }
    getList_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_GET_LIST)
            l_list := BasicArrayListD().jinit_BasicArrayListD_0()
            l_touchButtonLocationHelper := TouchButtonLocationHelper().jinit_TouchButtonLocationHelper_0()
            l_commonButtons := CommonButtons.getInstance_0()
            l_basicTouchButtonCellPositionFactory := BasicTouchButtonCellPositionFactory().jinit_BasicTouchButtonCellPositionFactory_0()
            l_LEFT := TouchButton.createButton_6(BasicTouchInputFactory.getInstance_0().f_LEFT, TouchButtonStrafeLeftResource.getInstance_0(), l_commonButtons.f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory.f_TOP_LEFT, l_touchButtonLocationHelper.getColumnsRemainderHalf_0(), l_touchButtonLocationHelper.getRowsRemainderHalf_0())
            l_RIGHT := TouchButton.createButton_6(BasicTouchInputFactory.getInstance_0().f_RIGHT, TouchButtonStrafeRightResource.getInstance_0(), l_commonButtons.f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory.f_TOP_RIGHT, l_touchButtonLocationHelper.getColumnsRemainderHalf_0(), l_touchButtonLocationHelper.getRowsRemainderHalf_0())
            l_START := TouchButton.createButton_6(BasicTouchInputFactory.getInstance_0().f_SPECIAL_BUTTON_FIVE, TouchButtonStartResource.getInstance_0(), l_commonButtons.f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory.f_BOTTOM_RIGHT, l_touchButtonLocationHelper.getColumnsRemainderHalf_0(), l_touchButtonLocationHelper.getRowsRemainderHalf_0())
            l_list.add_1(l_LEFT)
            l_list.add_1(l_RIGHT)
            l_list.add_1(l_START)
            return l_list
        } catch Any as jcaughtN69209e {
            jcaughtN69209 := JR.caught(jcaughtN69209e)
            if (JR.instanceOf(jcaughtN69209, "Exception")) {
                l_e := jcaughtN69209
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_LIST, l_e)
            return BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
            } else {
                throw jcaughtN69209
            }
        }
    }
}


