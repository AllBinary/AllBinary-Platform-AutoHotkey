; Generated Code Do Not Modify
; package org.allbinary.game.layer.special

class SpecialGameInputFactory extends JObject {
    static f_NO_SPECIAL_GAME_INPUT := JNull

    static __New() {
        if (this.Prototype.__Class != "SpecialGameInputFactory")
            return
        SpecialGameInputFactory.f_NO_SPECIAL_GAME_INPUT := SpecialGameInput().jinit_SpecialGameInput_0()
    }

    initFields_SpecialGameInputFactory() {
    }

    jinit_SpecialGameInputFactory_0() {
        this.jinit_JObject_0()
        this.initFields_SpecialGameInputFactory()
        return this
    }
}


