; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class CheatGameInputProcessor extends PlayerGameInput {
    f_PROCESS_GAME := JNull
    f_gameCanvas := JNull
    f_gameKeyFactory := JNull
    static f_inputProcessor := JNull

    static __New() {
        if (this.Prototype.__Class != "CheatGameInputProcessor")
            return
        CheatGameInputProcessor.f_inputProcessor := SpecialGameInputFactory.f_NO_SPECIAL_GAME_INPUT
    }

    initFields_CheatGameInputProcessor() {
        this.f_PROCESS_GAME := "processGame"
        this.f_gameKeyFactory := GameKeyFactory.getInstance_0()
    }
    jinit_CheatGameInputProcessor_1(l_gameCanvas) {
        this.jinit_PlayerGameInput_3(BasicArrayListD().jinit_BasicArrayListD_0(), BasicArrayListD().jinit_BasicArrayListD_0(), JR.i32(-(1)))
        this.initFields_CheatGameInputProcessor()
        this.f_gameCanvas := l_gameCanvas
        return this
    }
    update_0() {
        try {
            l_gameLayerManager := this.f_gameCanvas.getLayerManager_0()
            l_list := this.getGameKeyEventList_0()
            l_size := l_list.size_0()
            l_index := 0
            jforN83141 := true
            while ((jforN83141 ? (jforN83141 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_anyType := l_list.f_objectArray[l_index + 1]
                l_key := GameKeyEventUtil.getKey_1(l_anyType)
                if ((l_key == this.f_gameKeyFactory.f_LEVEL_DOWN.getId_0())) {
                    CheatGameInputProcessor.f_inputProcessor.strafeLeft_0()
                    break
                } else if ((l_key == this.f_gameKeyFactory.f_LEVEL_UP.getId_0())) {
                    CheatGameInputProcessor.f_inputProcessor.strafeRight_0()
                    break
                }
                if ((l_key == this.f_gameKeyFactory.f_LEFT.getId_0())) {
                    CheatGameInputProcessor.f_inputProcessor.left_0()
                    break
                } else if ((l_key == this.f_gameKeyFactory.f_RIGHT.getId_0())) {
                    CheatGameInputProcessor.f_inputProcessor.right_0()
                    break
                } else if ((l_key == this.f_gameKeyFactory.f_UP.getId_0())) {
                    CheatGameInputProcessor.f_inputProcessor.up_0()
                    break
                } else if ((l_key == this.f_gameKeyFactory.f_DOWN.getId_0())) {
                    CheatGameInputProcessor.f_inputProcessor.down_0()
                    break
                } else if ((l_key == this.f_gameKeyFactory.f_KEY_NUM1.getId_0())) {
                    CheatGameInputProcessor.f_inputProcessor.special1_2(l_gameLayerManager, GameKeyEvent.f_NONE)
                    break
                } else if ((l_key == this.f_gameKeyFactory.f_KEY_NUM3.getId_0())) {
                    CheatGameInputProcessor.f_inputProcessor.special2_2(l_gameLayerManager, GameKeyEvent.f_NONE)
                    break
                }
            }
            l_list.clear_0()
        } catch Any as jcaughtN82989e {
            jcaughtN82989 := JR.caught(jcaughtN82989e)
            if (JR.instanceOf(jcaughtN82989, "Exception")) {
                l_e := jcaughtN82989
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_UPDATE, l_e)
            } else {
                throw jcaughtN82989
            }
        }
    }
}


