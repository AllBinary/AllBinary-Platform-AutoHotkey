; Generated Code Do Not Modify
; package org.allbinary.graphics.displayable.command

class MyCommandsFactory extends JObject {
    f_NO_COMMAND := JNull
    f_GAUGE_CHANGE := JNull
    f_SET_DISPLAYABLE := JNull
    f_PAUSE_COMMAND := JNull
    f_RESUME_COMMAND := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "MyCommandsFactory")
            return
        MyCommandsFactory.f_instance := MyCommandsFactory().jinit_MyCommandsFactory_0()
    }

    initFields_MyCommandsFactory() {
        this.f_NO_COMMAND := Command().jinit_Command_4(StringUtil.getInstance_0().f_EMPTY_STRING, StringUtil.getInstance_0().f_EMPTY_STRING, JR.i32(-(1)), JR.i32(-(1)))
        this.f_GAUGE_CHANGE := Command().jinit_Command_4("GAUGE_CHANGE", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_ITEM, 1)
        this.f_SET_DISPLAYABLE := Command().jinit_Command_4("Display", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 2)
        this.f_PAUSE_COMMAND := Command().jinit_Command_4("Pause", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 0)
        this.f_RESUME_COMMAND := Command().jinit_Command_4("Resume", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 0)
    }
    static getInstance_0() {
        return MyCommandsFactory.f_instance
    }
    jinit_MyCommandsFactory_0() {
        this.jinit_JObject_0()
        this.initFields_MyCommandsFactory()
        return this
    }
}


