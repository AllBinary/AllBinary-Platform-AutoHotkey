; Generated Code Do Not Modify
; package org.allbinary.game.midlet

class CreateGameRunnable extends JObject {
    static jinterfaces := " Runnable "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_demoGameMidlet := JNull
    f_hashtable := JNull
    f_startGameMidletEvent := JNull

    initFields_CreateGameRunnable() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_CreateGameRunnable_2(l_demoGameMidlet, l_hashtable) {
        this.jinit_JObject_0()
        this.initFields_CreateGameRunnable()
        this.f_demoGameMidlet := l_demoGameMidlet
        this.f_hashtable := l_hashtable
        this.f_startGameMidletEvent := DemoGameMidletEvent().jinit_DemoGameMidletEvent_2(this, DemoGameMidletStateFactory.getInstance_0().f_START_GAME)
        return this
    }
    run_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START_RUNNABLE, this, this.f_commonStrings.f_RUN)
            l_progressCanvas := ProgressCanvasFactory.getInstance_0()
            this.f_demoGameMidlet.commandAction_2(MyCommandsFactory.getInstance_0().f_SET_DISPLAYABLE, l_progressCanvas)
            this.f_demoGameMidlet.stopGameCanvasRunnableInterface_0()
            this.f_demoGameMidlet.setGameCanvasRunnableInterface_1(this.f_demoGameMidlet.createGameCanvasRunnableInterface_0())
            this.f_demoGameMidlet.getGameCanvasRunnableInterface_0().setLoadStateHashtable_1(this.f_hashtable)
            this.f_demoGameMidlet.startGameCanvasRunnableInterface_0()
            DemoGameMidletEventHandler.getInstance_0().fireEvent_1(this.f_startGameMidletEvent)
            this.f_logUtil.putF_3(this.f_commonStrings.f_END_RUNNABLE, this, this.f_commonStrings.f_RUN)
        } catch Any as jcaughtN84072e {
            jcaughtN84072 := JR.caught(jcaughtN84072e)
            if (JR.instanceOf(jcaughtN84072, "Exception")) {
                l_e := jcaughtN84072
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN84072
            }
        }
    }
}


