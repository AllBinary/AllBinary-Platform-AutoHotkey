; Generated Code Do Not Modify
; package org.allbinary.content

class CommandUriAction extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CommandUriAction")
            return
        CommandUriAction.f_instance := CommandUriAction().jinit_CommandUriAction_0()
    }

    initFields_CommandUriAction() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_CommandUriAction_0() {
        this.jinit_JObject_0()
        this.initFields_CommandUriAction()
        return this
    }
    static getInstance_0() {
        return CommandUriAction.f_instance
    }
    add_2(l_command, l_url) {
    }
    process_1(l_command) {
    }
}


