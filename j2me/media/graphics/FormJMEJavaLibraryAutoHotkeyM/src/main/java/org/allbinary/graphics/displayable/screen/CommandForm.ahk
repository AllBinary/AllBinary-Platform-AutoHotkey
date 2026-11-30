; Generated Code Do Not Modify
; package org.allbinary.graphics.displayable.screen

class CommandForm extends Form {
    static jinterfaces := " MyCommandInterface MenuListener "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_repaintProcessor := JNull
    f_commandStack := JNull
    static f_NULL_COMMAND_FORM := JNull

    static __New() {
        if (this.Prototype.__Class != "CommandForm")
            return
        CommandForm.f_NULL_COMMAND_FORM := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_CommandForm() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_repaintProcessor := ScreenRepaintProcessorFactory.getInstance_0().create_1(this)
    }
    static getNullCommandForm_0() {
        if ((JR.eq(CommandForm.f_NULL_COMMAND_FORM, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            CommandForm.f_NULL_COMMAND_FORM := CommandForm().jinit_CommandForm_4(NullCommandListener.f_NULL_COMMAND_LISTENER, StringUtil.getInstance_0().f_EMPTY_STRING, BasicColorFactory.getInstance_0().f_BLACK, BasicColorFactory.getInstance_0().f_WHITE)
        }
        return CommandForm.f_NULL_COMMAND_FORM
    }
    jinit_CommandForm_4(l_commandListener, l_formTitle, l_backgrounBasicColor, l_foregroundBasicColor) {
        this.jinit_Form_1(l_formTitle)
        this.initFields_CommandForm()
        this.f_commandStack := StdUtil.getInstance_0().createStack_0()
        try {
            this.f_repaintProcessor.process_0()
        } catch Any as jcaughtN77156e {
            jcaughtN77156 := JR.caught(jcaughtN77156e)
            if (JR.instanceOf(jcaughtN77156, "Exception")) {
                l_e := jcaughtN77156
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_CONSTRUCTOR, l_e)
            } else {
                throw jcaughtN77156
            }
        }
        return this
    }
    initCommands_1(l_cmdListener) {
    }
    open_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "open")
    }
    close_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CLOSE)
    }
    update_0() {
        this.f_repaintProcessor.process_0()
    }
    getSourceId_0() {
        return 0
    }
    addCommand_1(l_command) {
        this.f_commandStack.push_1(l_command)
        super.addCommand_1(l_command)
    }
    removeAllCommands_0() {
        l_size := this.f_commandStack.size_0()
        l_index := 0
        jforN77915 := true
        while ((jforN77915 ? (jforN77915 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            super.removeCommand_1(this.f_commandStack.pop_0())
        }
    }
}


