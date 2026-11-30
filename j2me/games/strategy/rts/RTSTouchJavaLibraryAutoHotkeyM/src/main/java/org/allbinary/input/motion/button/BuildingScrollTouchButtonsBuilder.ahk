; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class BuildingScrollTouchButtonsBuilder extends BaseTouchInput {
    f_logUtil := JNull

    initFields_BuildingScrollTouchButtonsBuilder() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_BuildingScrollTouchButtonsBuilder_0() {
        this.jinit_BaseTouchInput_0()
        this.initFields_BuildingScrollTouchButtonsBuilder()
        return this
    }
    getList_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
            l_list := BasicArrayListD().jinit_BasicArrayListD_0()
            l_touchButtonLocationHelper := TouchButtonLocationHelper().jinit_TouchButtonLocationHelper_0()
            l_commonButtons := CommonButtons.getInstance_0()
            l_basicTouchButtonCellPositionFactory := BasicTouchButtonCellPositionFactory().jinit_BasicTouchButtonCellPositionFactory_0()
            l_LEFT := TouchButton.createButton_6(BasicTouchInputFactory.getInstance_0().f_LEFT, TouchButtonStrafeLeftResource.getInstance_0(), l_commonButtons.f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory.f_TOP_LEFT, l_touchButtonLocationHelper.getColumnsRemainderHalf_0(), l_touchButtonLocationHelper.getRowsRemainderHalf_0())
            l_RIGHT := TouchButton.createButton_6(BasicTouchInputFactory.getInstance_0().f_RIGHT, TouchButtonStrafeRightResource.getInstance_0(), l_commonButtons.f_NORMAL_BUTTON, l_basicTouchButtonCellPositionFactory.f_TOP_RIGHT, l_touchButtonLocationHelper.getColumnsRemainderHalf_0(), l_touchButtonLocationHelper.getRowsRemainderHalf_0())
            l_list.add_1(l_LEFT)
            l_list.add_1(l_RIGHT)
            return l_list
        } catch Any as jcaughtN69187e {
            jcaughtN69187 := JR.caught(jcaughtN69187e)
            if (JR.instanceOf(jcaughtN69187, "Exception")) {
                l_e := jcaughtN69187
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_CONSTRUCTOR, l_e)
            return BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
            } else {
                throw jcaughtN69187
            }
        }
    }
}


