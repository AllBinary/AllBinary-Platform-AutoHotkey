; Generated Code Do Not Modify
; package org.allbinary.game.init

class DefaultGameInitializationListener extends JObject {
    static jinterfaces := " GameInitializedListenerInterface "
    f_logUtil := JNull
    f_swtJOGLProcessor := JNull
    f_firstTime := false

    initFields_DefaultGameInitializationListener() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_swtJOGLProcessor := SWTJOGLProcessor.getInstance_0()
        this.f_firstTime := true
    }
    jinit_DefaultGameInitializationListener_0() {
        this.jinit_JObject_0()
        this.initFields_DefaultGameInitializationListener()
        l_gameInitializedEventHandler := GameInitializedEventHandler.getInstance_0()
        l_gameInitializedEventHandler.removeAllListeners_0()
        l_gameInitializedEventHandler.addListenerInterface_1(this)
        return this
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onGameInitialized_1(l_gameInitializedEvent) {
        l_ON_GAME_INITIALIZED := "onGameInitialized"
        l_commonStrings := CommonStrings.getInstance_0()
        try {
            this.f_logUtil.putF_3(l_commonStrings.f_START, this, l_ON_GAME_INITIALIZED)
            while ((!this.f_swtJOGLProcessor.isHolderCreated_0())) {
                this.f_logUtil.putF_3(l_commonStrings.f_UPDATE, this, l_ON_GAME_INITIALIZED)
                JThread.sleep_1(20)
            }
            FeatureResourceInitializationUtil.getInstance_0().init_1(l_gameInitializedEvent.getLevel_0())
            if (this.f_firstTime) {
                this.f_firstTime := false
            } else {
                this.f_swtJOGLProcessor.onSurfaceChanged_0()
            }
        } catch Any as jcaughtN77364e {
            jcaughtN77364 := JR.caught(jcaughtN77364e)
            if (JR.instanceOf(jcaughtN77364, "Exception")) {
                l_e := jcaughtN77364
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_ON_GAME_INITIALIZED, l_e)
            } else {
                throw jcaughtN77364
            }
        }
    }
}


