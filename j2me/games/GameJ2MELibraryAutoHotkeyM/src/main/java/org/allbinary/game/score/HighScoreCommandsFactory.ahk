; Generated Code Do Not Modify
; package org.allbinary.game.score

class HighScoreCommandsFactory extends HighScoreCommandsBaseFactory {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "HighScoreCommandsFactory")
            return
        HighScoreCommandsFactory.f_instance := HighScoreCommandsFactory().jinit_HighScoreCommandsFactory_0()
    }

    initFields_HighScoreCommandsFactory() {
    }
    static getInstance_0() {
        return HighScoreCommandsFactory.f_instance
    }
    jinit_HighScoreCommandsFactory_0() {
        this.jinit_HighScoreCommandsBaseFactory_1([HighScoreCommands.getInstance_0().f_PERSONAL, HighScoreCommands.getInstance_0().f_WORLD])
        this.initFields_HighScoreCommandsFactory()
        return this
    }
}


