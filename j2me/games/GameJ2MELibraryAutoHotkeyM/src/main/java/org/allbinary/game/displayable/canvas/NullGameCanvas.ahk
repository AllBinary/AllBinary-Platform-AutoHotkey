; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class NullGameCanvas extends AllBinaryGameCanvas {
    f_runningNull := false
    static f_instance := JNull
    static f_NO_GAME := "No Background Game"
    static f_TYPE := 1

    static __New() {
        if (this.Prototype.__Class != "NullGameCanvas")
            return
        NullGameCanvas.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_NullGameCanvas() {
        this.f_runningNull := true
    }
    static createNull_0() {
        try {
            return NullGameCanvas().jinit_NullGameCanvas_1(AllBinaryGameLayerManager.getNullInstance_0())
        } catch Any as jcaughtN83309e {
            jcaughtN83309 := JR.caught(jcaughtN83309e)
            if (JR.instanceOf(jcaughtN83309, "Exception")) {
                l_e := jcaughtN83309
            LogUtil.getInstance_0().put_4(CommonStrings.getInstance_0().f_EXCEPTION, "NullGameCanvas", CommonStrings.getInstance_0().f_GET_INSTANCE, l_e)
            throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
            } else {
                throw jcaughtN83309
            }
        }
    }
    static getInstance_0() {
        if ((JR.eq(NullGameCanvas.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            NullGameCanvas.f_instance := NullGameCanvas.createNull_0()
        }
        return NullGameCanvas.f_instance
    }
    static createCanvas_1(l_gameLayerManager) {
        l_nullGameCanvas := NullGameCanvas().jinit_NullGameCanvas_1(l_gameLayerManager)
        l_nullGameCanvas.setInitialized_1(true)
        l_nullGameCanvas.setTitle_1(NullGameCanvas.f_NO_GAME)
        return l_nullGameCanvas
    }
    jinit_NullGameCanvas_1(l_gameLayerManager) {
        this.jinit_AllBinaryGameCanvas_5(NullCommandListener.f_NULL_COMMAND_LISTENER, l_gameLayerManager, NoHighScoresFactory.getInstance_0(), BasicBuildGameInitializerFactory.f_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY, false)
        this.initFields_NullGameCanvas()
        super.setWait_1(1200)
        return this
    }
    isGameOver_0() {
        return false
    }
    setRunning_1(l_running) {
        this.f_runningNull := l_running
    }
    isRunning_0() {
        return this.f_runningNull
    }
    pause_0() {
        this.setPaused_1(true)
    }
    unPause_0() {
        this.setPaused_1(false)
    }
    initCommands_1(l_cmdListener) {
        this.removeAllCommands_0()
        this.setCommandListener_1(l_cmdListener)
    }
    buildGameInit_1(l_isProgress) {
    }
    draw_1_Graphics(l_graphics) {
    }
    run_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START_RUNNABLE, this, this.f_commonStrings.f_RUN)
            this.f_logUtil.putF_3(this.f_commonStrings.f_END_RUNNABLE, this, this.f_commonStrings.f_RUN)
        } catch Any as jcaughtN84731e {
            jcaughtN84731 := JR.caught(jcaughtN84731e)
            if (JR.instanceOf(jcaughtN84731, "Exception")) {
                l_e := jcaughtN84731
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN84731
            }
        }
    }
    getType_0() {
        return NullGameCanvas.f_TYPE
    }
    draw_1_GL(a1) {
        return JR.superCall(AllBinaryGameCanvas, this, "draw_1_GL", "draw_1", a1)
    }
    draw_1(a1) {
        if (JR.isA(a1, "Graphics"))
            return this.draw_1_Graphics(a1)
        return this.draw_1_GL(a1)
    }
}


