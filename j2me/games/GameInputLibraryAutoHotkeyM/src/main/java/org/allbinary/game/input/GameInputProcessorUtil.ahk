; Generated Code Do Not Modify
; package org.allbinary.game.input

class GameInputProcessorUtil extends JObject {

    initFields_GameInputProcessorUtil() {
    }

    jinit_GameInputProcessorUtil_0() {
        this.jinit_JObject_0()
        this.initFields_GameInputProcessorUtil()
        return this
    }
    static init_1(l_inputProcessorArray) {
        l_noInputProcessor := GameInputProcessor.getInstance_0()
        l_total := InputFactory.getInstance_0().f_MAX
        l_index := 0
        jforN66601 := true
        while ((jforN66601 ? (jforN66601 := false, true) : (l_index++, true)) && ((l_index < l_total))) {
            l_inputProcessorCanBeNull := l_inputProcessorArray[l_index + 1]
            if ((l_inputProcessorCanBeNull == JNull)) {
                l_inputProcessorArray[l_index + 1] := l_noInputProcessor
            }
        }
    }
}


