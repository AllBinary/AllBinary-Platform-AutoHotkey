; Generated Code Do Not Modify
; package org.allbinary.game.score

class HighScoreCommands extends JObject {
    f_DISPLAY := JNull
    f_PERSONAL := JNull
    f_WORLD := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "HighScoreCommands")
            return
        HighScoreCommands.f_instance := HighScoreCommands().jinit_HighScoreCommands_0()
    }

    initFields_HighScoreCommands() {
        this.f_DISPLAY := Command().jinit_Command_4("Scores", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 1)
        this.f_PERSONAL := Command().jinit_Command_4("Personal", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 1)
        this.f_WORLD := Command().jinit_Command_4("World", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 1)
    }

    jinit_HighScoreCommands_0() {
        this.jinit_JObject_0()
        this.initFields_HighScoreCommands()
        return this
    }
    static getInstance_0() {
        return HighScoreCommands.f_instance
    }
}


