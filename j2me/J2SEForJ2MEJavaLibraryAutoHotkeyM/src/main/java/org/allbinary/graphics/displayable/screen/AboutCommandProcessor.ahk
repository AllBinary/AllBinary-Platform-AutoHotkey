; Generated Code Do Not Modify
; package org.allbinary.graphics.displayable.screen

class AboutCommandProcessor extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AboutCommandProcessor")
            return
        AboutCommandProcessor.f_instance := AboutCommandProcessor().jinit_AboutCommandProcessor_0()
    }

    initFields_AboutCommandProcessor() {
    }

    jinit_AboutCommandProcessor_0() {
        this.jinit_JObject_0()
        this.initFields_AboutCommandProcessor()
        return this
    }
    static getInstance_0() {
        return AboutCommandProcessor.f_instance
    }
    process_3(l_midletCommandListener, l_command, l_canvas) {
        l_midletCommandListener.commandAction_2(l_command, l_canvas)
    }
}


