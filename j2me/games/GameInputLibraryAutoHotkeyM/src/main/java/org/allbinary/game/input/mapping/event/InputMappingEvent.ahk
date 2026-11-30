; Generated Code Do Not Modify
; package org.allbinary.game.input.mapping.event

class InputMappingEvent extends AllBinaryEventObject {
    f_inputToGameKeyMapping := JNull

    initFields_InputMappingEvent() {
        this.f_inputToGameKeyMapping := InputToGameKeyMapping.getNullInstance_0()
    }
    jinit_InputMappingEvent_1(l_anyType) {
        this.jinit_AllBinaryEventObject_1(l_anyType)
        this.initFields_InputMappingEvent()
        return this
    }
    setInputToGameKeyMapping_1(l_inputToGameKeyMapping) {
        this.f_inputToGameKeyMapping := l_inputToGameKeyMapping
    }
    getInputToGameKeyMapping_0() {
        return this.f_inputToGameKeyMapping
    }
}


