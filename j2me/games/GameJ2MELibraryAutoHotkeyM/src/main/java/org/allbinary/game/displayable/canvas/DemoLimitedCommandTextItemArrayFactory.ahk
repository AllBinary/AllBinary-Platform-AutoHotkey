; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class DemoLimitedCommandTextItemArrayFactory extends JObject {
    f_commandTextItemArrayFactory := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DemoLimitedCommandTextItemArrayFactory")
            return
        DemoLimitedCommandTextItemArrayFactory.f_instance := DemoLimitedCommandTextItemArrayFactory().jinit_DemoLimitedCommandTextItemArrayFactory_0()
    }

    initFields_DemoLimitedCommandTextItemArrayFactory() {
        this.f_commandTextItemArrayFactory := CommandTextItemArrayFactory().jinit_CommandTextItemArrayFactory_1(LimitCommandsVisitor().jinit_LimitCommandsVisitor_0())
    }

    jinit_DemoLimitedCommandTextItemArrayFactory_0() {
        this.jinit_JObject_0()
        this.initFields_DemoLimitedCommandTextItemArrayFactory()
        return this
    }
    static getInstance_0() {
        return DemoLimitedCommandTextItemArrayFactory.f_instance
    }
    getCommandTextItemArrayFactory_0() {
        return this.f_commandTextItemArrayFactory
    }
}


