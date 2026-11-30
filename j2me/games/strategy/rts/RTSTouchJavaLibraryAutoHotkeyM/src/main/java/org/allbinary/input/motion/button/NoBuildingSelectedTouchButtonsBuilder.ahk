; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class NoBuildingSelectedTouchButtonsBuilder extends BaseTouchInput {
    f_logUtil := JNull

    initFields_NoBuildingSelectedTouchButtonsBuilder() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_NoBuildingSelectedTouchButtonsBuilder_0() {
        this.jinit_BaseTouchInput_0()
        this.initFields_NoBuildingSelectedTouchButtonsBuilder()
        return this
    }
    getList_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
            l_list := BasicArrayListD().jinit_BasicArrayListD_0()
            l_list.addAllList_1(BasicTouchButtonsBuilder().jinit_BasicTouchButtonsBuilder_0().getList_0())
            l_list.addAllList_1(BuildingScrollTouchButtonsBuilder().jinit_BuildingScrollTouchButtonsBuilder_0().getList_0())
            return l_list
        } catch Any as jcaughtN67931e {
            jcaughtN67931 := JR.caught(jcaughtN67931e)
            if (JR.instanceOf(jcaughtN67931, "Exception")) {
                l_e := jcaughtN67931
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_CONSTRUCTOR, l_e)
            return BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
            } else {
                throw jcaughtN67931
            }
        }
    }
}


