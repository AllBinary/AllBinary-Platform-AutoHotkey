; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class UpgradeDowngradeTouchButtonsBuilder extends BaseTouchInput {
    f_logUtil := JNull

    initFields_UpgradeDowngradeTouchButtonsBuilder() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_UpgradeDowngradeTouchButtonsBuilder_0() {
        this.jinit_BaseTouchInput_0()
        this.initFields_UpgradeDowngradeTouchButtonsBuilder()
        return this
    }
    getList_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
            l_list := BasicArrayListD().jinit_BasicArrayListD_0()
            l_touchButtonLocationHelper := TouchButtonLocationHelper().jinit_TouchButtonLocationHelper_0()
            l_cellPositionFactory := CellPositionFactory.getInstance_0()
            l_basicTouchButtonCellPositionFactory := BasicTouchButtonCellPositionFactory().jinit_BasicTouchButtonCellPositionFactory_0()
            if (((!JR.eq(l_basicTouchButtonCellPositionFactory.f_SECOND_FROM_TOP_LEFT, l_cellPositionFactory.f_NONE)) && (!JR.eq(l_basicTouchButtonCellPositionFactory.f_SECOND_FROM_TOP_RIGHT, l_cellPositionFactory.f_NONE)))) {
                l_commonButtons := CommonButtons.getInstance_0()
                l_UP := TouchButton.createButton_6(BasicTouchInputFactory.getInstance_0().f_SPECIAL_BUTTON_TWO, TouchButtonUpgradeResource.getInstance_0(), l_commonButtons.f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory.f_SECOND_FROM_TOP_LEFT, l_touchButtonLocationHelper.getColumnsRemainderHalf_0(), l_touchButtonLocationHelper.getRowsRemainderHalf_0())
                l_DOWN := TouchButton.createButton_6(BasicTouchInputFactory.getInstance_0().f_SPECIAL_BUTTON_ONE, TouchButtonDowngradeResource.getInstance_0(), l_commonButtons.f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory.f_SECOND_FROM_TOP_RIGHT, l_touchButtonLocationHelper.getColumnsRemainderHalf_0(), l_touchButtonLocationHelper.getRowsRemainderHalf_0())
                l_list.add_1(l_UP)
                l_list.add_1(l_DOWN)
            }
            return l_list
        } catch Any as jcaughtN69359e {
            jcaughtN69359 := JR.caught(jcaughtN69359e)
            if (JR.instanceOf(jcaughtN69359, "Exception")) {
                l_e := jcaughtN69359
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_CONSTRUCTOR, l_e)
            return BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
            } else {
                throw jcaughtN69359
            }
        }
    }
}


