; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class EndLevelTouchButtonsBuilder extends TouchButtonsListBuilder {
    f_logUtil := JNull

    initFields_EndLevelTouchButtonsBuilder() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_EndLevelTouchButtonsBuilder_0() {
        this.jinit_TouchButtonsListBuilder_0()
        this.initFields_EndLevelTouchButtonsBuilder()
        return this
    }
    getList_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
            l_list := BasicArrayListD().jinit_BasicArrayListD_0()
            l_list.addAllList_1(BasicTouchButtonsBuilder().jinit_BasicTouchButtonsBuilder_0().getList_0())
            l_list.addAllList_1(BuildingScrollTouchButtonsBuilder().jinit_BuildingScrollTouchButtonsBuilder_0().getList_0())
            l_list.addAllList_1(UpgradeDowngradeTouchButtonsBuilder().jinit_UpgradeDowngradeTouchButtonsBuilder_0().getList_0())
            this.addList_1(l_list)
            return l_list
        } catch Any as jcaughtN67975e {
            jcaughtN67975 := JR.caught(jcaughtN67975e)
            if (JR.instanceOf(jcaughtN67975, "Exception")) {
                l_e := jcaughtN67975
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_CONSTRUCTOR, l_e)
            return BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
            } else {
                throw jcaughtN67975
            }
        }
    }
}


