; Generated Code Do Not Modify
; package org.allbinary.game.midlet

class DemoRunnable extends JObject {
    static jinterfaces := " Runnable "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_demoGameMidlet := JNull
    f_startDemoGameMidletEvent := JNull

    initFields_DemoRunnable() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_DemoRunnable_1(l_demoGameMidlet) {
        this.jinit_JObject_0()
        this.initFields_DemoRunnable()
        this.f_demoGameMidlet := l_demoGameMidlet
        this.f_startDemoGameMidletEvent := DemoGameMidletEvent().jinit_DemoGameMidletEvent_2(this.f_demoGameMidlet, DemoGameMidletStateFactory.getInstance_0().f_START_DEMO)
        return this
    }
    run_0() {
        try {
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(CommonLabels.getInstance_0().f_START_LABEL).append_1("GameCanvasRunnableInterface").toString_0(), this, this.f_commonStrings.f_RUN)
            this.f_demoGameMidlet.commandAction_2(MyCommandsFactory.getInstance_0().f_SET_DISPLAYABLE, ProgressCanvasFactory.getInstance_0())
            this.f_demoGameMidlet.setGameCanvasRunnableInterface_1(this.f_demoGameMidlet.createDemoGameCanvasRunnableInterface_0())
            this.f_demoGameMidlet.demoSetup_0()
            DemoGameMidletEventHandler.getInstance_0().fireEvent_1(this.f_startDemoGameMidletEvent)
            this.f_demoGameMidlet.startGameCanvasRunnableInterface_0()
            this.f_demoGameMidlet.postDemoSetup_0()
            this.f_logUtil.putF_3(this.f_commonStrings.f_END_RUNNABLE, this, this.f_commonStrings.f_RUN)
        } catch Any as jcaughtN77251e {
            jcaughtN77251 := JR.caught(jcaughtN77251e)
            if (JR.instanceOf(jcaughtN77251, "Exception")) {
                l_e := jcaughtN77251
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN77251
            }
        }
    }
}


