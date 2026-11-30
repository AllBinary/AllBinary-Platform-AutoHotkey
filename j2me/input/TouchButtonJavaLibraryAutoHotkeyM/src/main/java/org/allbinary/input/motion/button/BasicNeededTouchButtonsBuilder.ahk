; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class BasicNeededTouchButtonsBuilder extends BaseTouchInput {
    f_logUtil := JNull

    initFields_BasicNeededTouchButtonsBuilder() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_BasicNeededTouchButtonsBuilder_0() {
        this.jinit_BaseTouchInput_0()
        this.initFields_BasicNeededTouchButtonsBuilder()
        return this
    }
    getList_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
            l_list := BasicArrayListD().jinit_BasicArrayListD_0()
            l_touchButtonLocationHelper := TouchButtonLocationHelper().jinit_TouchButtonLocationHelper_0()
            l_basicTouchButtonCellPositionFactory := BasicTouchButtonCellPositionFactory().jinit_BasicTouchButtonCellPositionFactory_0()
            l_commonButtons := CommonButtons.getInstance_0()
            l_animationInterface := NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
            l_UP := TouchButton().jinit_TouchButton_7(BasicTouchInputFactory.getInstance_0().f_UP, l_animationInterface, l_animationInterface, l_commonButtons.f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory.f_SECOND_FROM_BOTTOM_LEFT, l_touchButtonLocationHelper.getColumnsRemainderHalf_0(), l_touchButtonLocationHelper.getRowsRemainderHalf_0())
            l_DOWN := TouchButton().jinit_TouchButton_7(BasicTouchInputFactory.getInstance_0().f_DOWN, l_animationInterface, l_animationInterface, l_commonButtons.f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory.f_BOTTOM_LEFT, l_touchButtonLocationHelper.getColumnsRemainderHalf_0(), l_touchButtonLocationHelper.getRowsRemainderHalf_0())
            l_LEFT := TouchButton().jinit_TouchButton_7(BasicTouchInputFactory.getInstance_0().f_LEFT, l_animationInterface, l_animationInterface, l_commonButtons.f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory.f_BOTTOM_SECOND_FROM_RIGHT, l_touchButtonLocationHelper.getColumnsRemainderHalf_0(), l_touchButtonLocationHelper.getRowsRemainderHalf_0())
            l_RIGHT := TouchButton().jinit_TouchButton_7(BasicTouchInputFactory.getInstance_0().f_RIGHT, l_animationInterface, l_animationInterface, l_commonButtons.f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory.f_BOTTOM_RIGHT, l_touchButtonLocationHelper.getColumnsRemainderHalf_0(), l_touchButtonLocationHelper.getRowsRemainderHalf_0())
            l_list.add_1(l_UP)
            l_list.add_1(l_DOWN)
            l_list.add_1(l_LEFT)
            l_list.add_1(l_RIGHT)
            return l_list
        } catch Any as jcaughtN69396e {
            jcaughtN69396 := JR.caught(jcaughtN69396e)
            if (JR.instanceOf(jcaughtN69396, "Exception")) {
                l_e := jcaughtN69396
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_LIST, l_e)
            return BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
            } else {
                throw jcaughtN69396
            }
        }
    }
}


