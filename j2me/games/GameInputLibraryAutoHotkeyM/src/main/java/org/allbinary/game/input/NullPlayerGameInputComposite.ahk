; Generated Code Do Not Modify
; package org.allbinary.game.input

class NullPlayerGameInputComposite extends JObject {
    static jinterfaces := " PlayerGameInputCompositeInterface "
    static f_NULL_PLAYER_GAME_INPUT_COMPOSITE := JNull

    static __New() {
        if (this.Prototype.__Class != "NullPlayerGameInputComposite")
            return
        NullPlayerGameInputComposite.f_NULL_PLAYER_GAME_INPUT_COMPOSITE := NullPlayerGameInputComposite().jinit_NullPlayerGameInputComposite_0()
    }

    initFields_NullPlayerGameInputComposite() {
    }

    jinit_NullPlayerGameInputComposite_0() {
        this.jinit_JObject_0()
        this.initFields_NullPlayerGameInputComposite()
        return this
    }
    getName_0() {
        return StringUtil.getInstance_0().f_EMPTY_STRING
    }
    processInput_1(l_layerManager) {
    }
    initInputProcessors_0() {
    }
    getPlayerGameInput_0() {
        return NoPlayerGameInput.getInstance_0()
    }
}


