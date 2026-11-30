; Generated Code Do Not Modify
; package org.allbinary.game.layer.special

class AnalogInputBuilder extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AnalogInputBuilder")
            return
        AnalogInputBuilder.f_instance := AnalogInputBuilder().jinit_AnalogInputBuilder_0()
    }

    initFields_AnalogInputBuilder() {
    }

    jinit_AnalogInputBuilder_0() {
        this.jinit_JObject_0()
        this.initFields_AnalogInputBuilder()
        return this
    }
    static getInstance_0() {
        return AnalogInputBuilder.f_instance
    }
    disable_2(l_inputProcessorArray, l_collidableDestroyableDamageableLayer) {
        l_inputProcessorArray[Canvas.f_UP + 1] := SpecialUpGameInputProcessor().jinit_SpecialUpGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
        l_inputProcessorArray[Canvas.f_DOWN + 1] := SpecialDownGameInputProcessor().jinit_SpecialDownGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
        l_inputProcessorArray[Canvas.f_RIGHT + 1] := SpecialRightGameInputProcessor().jinit_SpecialRightGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
        l_inputProcessorArray[Canvas.f_LEFT + 1] := SpecialLeftGameInputProcessor().jinit_SpecialLeftGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
        l_inputProcessorArray[Canvas.f_KEY_NUM0 + 1] := Special1GameInputProcessor().jinit_Special1GameInputProcessor_1(l_collidableDestroyableDamageableLayer)
        l_inputProcessorArray[Canvas.f_KEY_NUM5 + 1] := Special3GameInputProcessor().jinit_Special3GameInputProcessor_1(l_collidableDestroyableDamageableLayer)
    }
    enable_2(l_inputProcessorArray, l_collidableDestroyableDamageableLayer) {
        l_inputProcessorArray[Canvas.f_UP + 1] := SpecialAnalogUpGameInputProcessor().jinit_SpecialAnalogUpGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
        l_inputProcessorArray[Canvas.f_DOWN + 1] := SpecialAnalogDownGameInputProcessor().jinit_SpecialAnalogDownGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
        l_inputProcessorArray[Canvas.f_RIGHT + 1] := SpecialAnalogRightGameInputProcessor().jinit_SpecialAnalogRightGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
        l_inputProcessorArray[Canvas.f_LEFT + 1] := SpecialAnalogLeftGameInputProcessor().jinit_SpecialAnalogLeftGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
        l_inputProcessorArray[Canvas.f_KEY_NUM0 + 1] := SpecialAnalogLeftTriggerGameInputProcessor().jinit_SpecialAnalogLeftTriggerGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
        l_inputProcessorArray[Canvas.f_KEY_NUM5 + 1] := SpecialAnalogRightTriggerGameInputProcessor().jinit_SpecialAnalogRightTriggerGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
    }
}


