; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class GameLimitedCommandTextItemArrayFactory extends JObject {
    f_commandTextItemArrayFactory := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameLimitedCommandTextItemArrayFactory")
            return
        GameLimitedCommandTextItemArrayFactory.f_instance := GameLimitedCommandTextItemArrayFactory().jinit_GameLimitedCommandTextItemArrayFactory_0()
    }

    initFields_GameLimitedCommandTextItemArrayFactory() {
        this.f_commandTextItemArrayFactory := CommandTextItemArrayFactory().jinit_CommandTextItemArrayFactory_1(LimitCommandsVisitor().jinit_LimitCommandsVisitor_0())
    }

    jinit_GameLimitedCommandTextItemArrayFactory_0() {
        this.jinit_JObject_0()
        this.initFields_GameLimitedCommandTextItemArrayFactory()
        return this
    }
    static getInstance_0() {
        return GameLimitedCommandTextItemArrayFactory.f_instance
    }
    getCommandTextItemArrayFactory_0() {
        return this.f_commandTextItemArrayFactory
    }
}


