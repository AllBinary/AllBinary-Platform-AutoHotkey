; Generated Code Do Not Modify
; package org.allbinary.game.input

class GameInputProcessorComposite extends PlayerGameInput {
    f_name := JNull
    f_gameInputProcessorInterface := JNull
    f_NAME_LABEL := JNull

    initFields_GameInputProcessorComposite() {
        this.f_NAME_LABEL := " GameInputProcessorInterface: "
    }
    jinit_GameInputProcessorComposite_2(l_name, l_gameInputProcessorInterface) {
        this.jinit_PlayerGameInput_3(BasicArrayListD().jinit_BasicArrayListD_0(), BasicArrayListD().jinit_BasicArrayListD_0(), JR.i32(-(1)))
        this.initFields_GameInputProcessorComposite()
        this.f_name := l_name
        this.f_gameInputProcessorInterface := l_gameInputProcessorInterface
        return this
    }
    update_0() {
        try {
            l_list := this.getGameKeyEventList_0()
            this.f_gameInputProcessorInterface.onInput_1(l_list)
        } catch Any as jcaughtN68235e {
            jcaughtN68235 := JR.caught(jcaughtN68235e)
            if (JR.instanceOf(jcaughtN68235, "Exception")) {
                l_e := jcaughtN68235
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_UPDATE, l_e)
            } else {
                throw jcaughtN68235
            }
        }
    }
    toString_0() {
        return StringMaker().jinit_StringMaker_0().append_1(super.toString_0()).append_1(this.f_NAME_LABEL).append_1(this.f_name).toString_0()
    }
}


