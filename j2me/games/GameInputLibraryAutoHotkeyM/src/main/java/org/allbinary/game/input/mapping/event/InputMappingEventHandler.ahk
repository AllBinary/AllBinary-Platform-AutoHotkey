; Generated Code Do Not Modify
; package org.allbinary.game.input.mapping.event

class InputMappingEventHandler extends BasicEventHandler {
    static f_gameKeyEventHandler := JNull

    static __New() {
        if (this.Prototype.__Class != "InputMappingEventHandler")
            return
        InputMappingEventHandler.f_gameKeyEventHandler := InputMappingEventHandler().jinit_InputMappingEventHandler_0()
    }

    initFields_InputMappingEventHandler() {
    }
    jinit_InputMappingEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_InputMappingEventHandler()
        return this
    }
    static getInstance_0() {
        return InputMappingEventHandler.f_gameKeyEventHandler
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_inputMappingEventListenerInterface := l_eventListenerInterface
        l_inputMappingEventListenerInterface.onInputMappingEvent_1(l_eventObject)
    }
}


