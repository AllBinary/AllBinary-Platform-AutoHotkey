; Generated Code Do Not Modify
; package org.allbinary.gui.dialog

class ExitCloseListener extends JObject {
    static jinterfaces := " CloseJDialogListenerInterface "

    initFields_ExitCloseListener() {
    }
    jinit_ExitCloseListener_0() {
        this.jinit_JObject_0()
        this.initFields_ExitCloseListener()
        return this
    }
    onClose_0() {
        System.exit_1(JR.i32(-(1)))
    }
}


