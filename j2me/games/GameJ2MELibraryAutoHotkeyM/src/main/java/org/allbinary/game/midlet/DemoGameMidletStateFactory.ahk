; Generated Code Do Not Modify
; package org.allbinary.game.midlet

class DemoGameMidletStateFactory extends JObject {
    f_NONE := JNull
    f_START_DEMO := JNull
    f_START_GAME := JNull
    f_START_INPUT_MAPPING := JNull
    static f_STATE := JNull

    static __New() {
        if (this.Prototype.__Class != "DemoGameMidletStateFactory")
            return
        DemoGameMidletStateFactory.f_STATE := DemoGameMidletStateFactory().jinit_DemoGameMidletStateFactory_0()
    }

    initFields_DemoGameMidletStateFactory() {
        this.f_NONE := DemoGameMidletState().jinit_DemoGameMidletState_0()
        this.f_START_DEMO := DemoGameMidletState().jinit_DemoGameMidletState_0()
        this.f_START_GAME := DemoGameMidletState().jinit_DemoGameMidletState_0()
        this.f_START_INPUT_MAPPING := DemoGameMidletState().jinit_DemoGameMidletState_0()
    }
    jinit_DemoGameMidletStateFactory_0() {
        this.jinit_JObject_0()
        this.initFields_DemoGameMidletStateFactory()
        return this
    }
    static getInstance_0() {
        return DemoGameMidletStateFactory.f_STATE
    }
}


