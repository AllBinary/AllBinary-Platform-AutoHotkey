; Generated Code Do Not Modify
; package org.allbinary.game.score

class HighScoreCommandsBaseFactory extends JObject {
    f_logUtil := JNull
    f_HIGH_SCORE_COMMANDS := JNull

    initFields_HighScoreCommandsBaseFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_HighScoreCommandsBaseFactory_1(l_HIGH_SCORE_COMMANDS) {
        this.jinit_JObject_0()
        this.initFields_HighScoreCommandsBaseFactory()
        this.f_HIGH_SCORE_COMMANDS := l_HIGH_SCORE_COMMANDS
        return this
    }
    isHighScoreCommand_1(l_command) {
        l_index := JR.i32(this.f_HIGH_SCORE_COMMANDS.Length - 1)
        jforN69097 := true
        while ((jforN69097 ? (jforN69097 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            if ((JR.eq(l_command, this.f_HIGH_SCORE_COMMANDS[l_index + 1]))) {
                return true
            }
        }
        return false
    }
    getIndex_1(l_command) {
        l_index := JR.i32(this.f_HIGH_SCORE_COMMANDS.Length - 1)
        jforN69301 := true
        while ((jforN69301 ? (jforN69301 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            if ((JR.eq(l_command, this.f_HIGH_SCORE_COMMANDS[l_index + 1]))) {
                return l_index
            }
        }
        throw JR.throwable(Exception().jinit_Exception_1("No Such Command"))
    }
}


