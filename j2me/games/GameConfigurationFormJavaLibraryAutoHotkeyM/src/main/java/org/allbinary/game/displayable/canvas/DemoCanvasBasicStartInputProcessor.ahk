; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class DemoCanvasBasicStartInputProcessor extends BasicMenuInputProcessor {

    initFields_DemoCanvasBasicStartInputProcessor() {
    }
    jinit_DemoCanvasBasicStartInputProcessor_2(l_gameKeyEventList, l_gameCanvas) {
        this.jinit_BasicMenuInputProcessor_3(l_gameKeyEventList, JR.i32(-(1)), l_gameCanvas)
        this.initFields_DemoCanvasBasicStartInputProcessor()
        return this
    }
    processInputList_0() {
        l_list := this.getGameKeyEventList_0()
        l_size := l_list.size_0()
        l_gameKeyEvent := JNull
        l_index := 0
        jforN76747 := true
        while ((jforN76747 ? (jforN76747 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_gameKeyEvent := l_list.f_objectArray[l_index + 1]
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Start GameKey: ").append_1(StringUtil.getInstance_0().toString_1(l_gameKeyEvent)).toString_0(), this, GameInputStrings.getInstance_0().f_PROCESS_INPUT)
        }
        this.getCanvas_0().getCustomCommandListener_0().commandAction_2(GameCommandsFactory.getInstance_0().f_START_COMMAND, NullCanvas.f_NULL_CANVAS)
        return l_size
    }
}


