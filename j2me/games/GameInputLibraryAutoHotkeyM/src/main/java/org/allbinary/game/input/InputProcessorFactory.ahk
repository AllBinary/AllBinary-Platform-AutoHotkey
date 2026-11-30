; Generated Code Do Not Modify
; package org.allbinary.game.input

class InputProcessorFactory extends JObject {
    f_inputProcessor := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "InputProcessorFactory")
            return
        InputProcessorFactory.f_instance := InputProcessorFactory().jinit_InputProcessorFactory_0()
    }

    initFields_InputProcessorFactory() {
        this.f_inputProcessor := InputProcessor().jinit_InputProcessor_0()
    }

    jinit_InputProcessorFactory_0() {
        this.jinit_JObject_0()
        this.initFields_InputProcessorFactory()
        return this
    }
    static getInstance_0() {
        return InputProcessorFactory.f_instance
    }
    getInputProcessor_0() {
        return this.f_inputProcessor
    }
}


