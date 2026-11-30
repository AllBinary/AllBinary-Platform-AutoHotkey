; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class CommandRunnable extends JObject {
    static jinterfaces := " Runnable "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_commandFormInputProcessor := JNull
    f_command := JNull

    initFields_CommandRunnable() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_CommandRunnable_2(l_commandFormInputProcessor, l_command) {
        this.jinit_JObject_0()
        this.initFields_CommandRunnable()
        this.f_commandFormInputProcessor := l_commandFormInputProcessor
        this.f_command := l_command
        return this
    }
    run_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START_RUNNABLE, this, this.f_commonStrings.f_RUN)
            l_canvas := this.f_commandFormInputProcessor.getCanvas_0()
            l_commandListener := l_canvas.getCustomCommandListener_0()
            l_commandListener.commandAction_2(this.f_command, l_canvas)
            this.f_logUtil.putF_3(this.f_commonStrings.f_END_RUNNABLE, this, this.f_commonStrings.f_RUN)
        } catch Any as jcaughtN78269e {
            jcaughtN78269 := JR.caught(jcaughtN78269e)
            if (JR.instanceOf(jcaughtN78269, "Exception")) {
                l_e := jcaughtN78269
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN78269
            }
        }
    }
}


