; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class StartCanvas extends RunnableCanvas {
    static jinterfaces := " GameCanvasRunnableInterface MenuListener DisplayChangeEventListener "
    f_basicColorFactory := JNull
    f_features := JNull
    f_openGLFeatureFactory := JNull
    f_myCommandsFactory := JNull
    f_gameAdStateFactory := JNull
    f_gameStateFactory := JNull
    f_gameInputStrings := JNull
    f_formUtil := JNull
    f_basicGameDemoPaintable := JNull
    f_specialAnimationInterface := JNull
    f_paintedSpecialAnimationInterface := JNull
    f_fullScreenUtil := JNull
    f_highScoresHelper := JNull
    f_realHighScoresPaintable := JNull
    f_highScoresPaintable := JNull
    f_state := 0
    f_timeDelayHelper := JNull
    f_highScoresFactoryInterface := JNull
    f_menuInputProcessor := JNull
    f_menuForm := JNull
    f_gameInitializationInterfaceFactoryInterface := JNull
    f_initialized := false
    f_defaultPaintableInterface := JNull
    f_paintableInterface := JNull
    f_overlayPaintable := JNull
    f_tempWait := 0
    f_inputToGameKeyMapping := JNull
    f_gameRunnable := JNull
    f_progressPaintable := JNull
    f_isSingleKeyRepeatableProcessing := false
    f_NONE := JNull
    f_gameKeyEventFactory := JNull
    f_SET_STATE := JNull
    f_baseGameStatistics := JNull
    static f_id := 0
    static f_BOT_GAME_STATS := "Bot Game Statistics: "

    initFields_StartCanvas() {
        this.f_basicColorFactory := BasicColorFactory.getInstance_0()
        this.f_features := Features.getInstance_0()
        this.f_openGLFeatureFactory := OpenGLFeatureFactory.getInstance_0()
        this.f_myCommandsFactory := MyCommandsFactory.getInstance_0()
        this.f_gameAdStateFactory := GameAdStateFactory.getInstance_0()
        this.f_gameStateFactory := GameStateFactory.getInstance_0()
        this.f_gameInputStrings := GameInputStrings.getInstance_0()
        this.f_formUtil := FormUtil.getInstance_0()
        this.f_basicGameDemoPaintable := StatePaintableFactory.getInstance_0()
        this.f_specialAnimationInterface := SpecialAnimation.getInstance_0()
        this.f_paintedSpecialAnimationInterface := SpecialAnimation.getInstance_0()
        this.f_fullScreenUtil := FullScreenUtil.getInstance_0()
        this.f_highScoresHelper := HighScoresHelper().jinit_HighScoresHelper_0()
        this.f_realHighScoresPaintable := HighScoresPaintable().jinit_HighScoresPaintable_0()
        this.f_highScoresPaintable := NullPaintable.getInstance_0()
        this.f_state := 0
        this.f_timeDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(6000)
        this.f_menuInputProcessor := NoMenuInputProcessor.getInstance_0()
        this.f_menuForm := ScrollSelectionForm.getNullScrollSelectionForm_0()
        this.f_defaultPaintableInterface := NullPaintable.getInstance_0()
        this.f_paintableInterface := NullPaintable.getInstance_0()
        this.f_tempWait := NullWaitGameRunnable.getInstance_0().f_WAIT
        this.f_inputToGameKeyMapping := PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0()
        this.f_gameRunnable := NullWaitGameRunnable.getInstance_0()
        this.f_progressPaintable := ProgressCanvasFactory.getLazyInstance_0()
        this.f_isSingleKeyRepeatableProcessing := this.f_features.isFeature_1(InputFeatureFactory.getInstance_0().f_SINGLE_KEY_REPEAT_PRESS)
        this.f_NONE := GameKeyFactory.getInstance_0().f_NONE
        this.f_gameKeyEventFactory := GameKeyEventFactory.getInstance_0()
        this.f_SET_STATE := "setState"
        this.f_baseGameStatistics := GameStatisticsFactory.getInstance_0()
    }
    jinit_StartCanvas_7(l_abeClientInformation, l_commandListener, l_highScoresFactoryInterface, l_paintable, l_overlayPaintable, l_gameInitializationInterfaceFactoryInterface, l_isContinue) {
        this.jinit_RunnableCanvas_3(l_commandListener, CurrentDisplayableFactory.getInstance_0().f_DEFAULT_CHILD_NAME_LIST, true)
        this.initFields_StartCanvas()
        this.setWait_1(NullWaitGameRunnable.getInstance_0().f_WAIT)
        this.f_gameInitializationInterfaceFactoryInterface := l_gameInitializationInterfaceFactoryInterface
        GameInitializationUtil.getInstance_0().initDemo_3(l_abeClientInformation, this, l_gameInitializationInterfaceFactoryInterface)
        ResizableListenerHandler.getInstance_0().fireEvent_1(false)
        this.f_overlayPaintable := l_overlayPaintable
        this.f_highScoresFactoryInterface := l_highScoresFactoryInterface
        this.setDefaultPaintableInterface_1(l_paintable)
        this.setPaintableInterface_1(this.getDefaultPaintableInterface_0())
        if (l_isContinue) {
            this.addCommand_1(GameCommandsFactory.getInstance_0().f_CONTINUE_COMMAND)
        }
        if (ChangedGameFeatureListener.getInstance_0().isChangedFeature_1(GameFeatureFactory.getInstance_0().f_SOUND)) {
            this.mediaInit_0()
        }
        DisplayChangeEventHandler.getInstance_0().addListenerInterface_1(this)
        return this
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onDisplayChangeEvent_1(l_displayChangeEvent) {
        try {
            l_scrollSelectionForm := this.getMenuForm_0()
            if ((l_scrollSelectionForm != JNull)) {
                l_formType := FormTypeFactory.getInstance_0().getFormType_0()
                l_rectangle := this.f_formUtil.createFormRectangle_0()
                l_scrollSelectionForm.init_2(l_rectangle, l_formType)
            }
            this.f_overlayPaintable.init_0()
        } catch Any as jcaughtN98596e {
            jcaughtN98596 := JR.caught(jcaughtN98596e)
            if (JR.instanceOf(jcaughtN98596, "Exception")) {
                l_e := jcaughtN98596
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_canvasStrings.f_ON_DISPLAY_CHANGE_EVENT, l_e)
            } else {
                throw jcaughtN98596
            }
        }
    }
    getCustomCommands_0() {
        l_gameCommandsFactory := GameCommandsFactory.getInstance_0()
        if (J2MEUtil.isHTML_0()) {
            l_commandArray := [l_gameCommandsFactory.f_START_COMMAND, HighScoreCommands.getInstance_0().f_DISPLAY, GameInputMappingCanvas.f_DISPLAY, l_gameCommandsFactory.f_DISPLAY_ABOUT]
            return l_commandArray
        } else {
            l_commandList := BasicArrayListD().jinit_BasicArrayListD_0()
            l_commandList.add_1(l_gameCommandsFactory.f_START_COMMAND)
            l_inApplicationPurchaseFactory := InApplicationPurchaseFactory.getInstance_0()
            if (l_inApplicationPurchaseFactory.isEnabled_0()) {
                l_list := LockableFeatureFactory.getInstance_0().getList_0()
                if (((l_list.size_0() > 0) && (!l_inApplicationPurchaseFactory.isPurchased_1(l_list.get_1(0))))) {
                    l_commandList.add_1(l_gameCommandsFactory.f_BUY_COMMAND)
                }
            }
            l_commandList.add_1(HighScoreCommands.getInstance_0().f_DISPLAY)
            try {
                l_isOverScan := OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0().isOverScan_0()
                if (SWTUtil.f_isSWT) {
                    l_commandList.add_1(GameInputMappingCanvas.f_DISPLAY)
                } else if ((!l_isOverScan)) {
                    l_commandList.add_1(l_gameCommandsFactory.f_DISPLAY_OPTIONS)
                    l_commandList.add_1(l_gameCommandsFactory.f_DISPLAY_LOAD_FORM)
                    l_commandList.add_1(GameInputMappingCanvas.f_DISPLAY)
                }
            } catch Any as jcaughtN99478e {
                jcaughtN99478 := JR.caught(jcaughtN99478e)
                if (JR.instanceOf(jcaughtN99478, "Exception")) {
                    l_e := jcaughtN99478
                } else {
                    throw jcaughtN99478
                }
            }
            l_commandList.add_1(l_gameCommandsFactory.f_DISPLAY_ABOUT)
            l_commandArray := l_commandList.toArray_0()
            return l_commandArray
        }
    }
    initCommands_1(l_cmdListener) {
        this.removeAllCommands_0()
        l_commandArray := this.getCustomCommands_0()
        l_size := l_commandArray.Length
        l_index := 0
        jforN100186 := true
        while ((jforN100186 ? (jforN100186 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            this.addCommand_1(l_commandArray[l_index + 1])
        }
        CustomGameMenuUtil.add_1(this)
        this.setCommandListener_1(l_cmdListener)
    }
    initPostPaint_0() {
    }
    mediaInit_0() {
        AllBinaryMediaManager.init_1(EarlySoundsFactory.getInstance_0())
    }
    itemStateChanged_1(l_item) {
        ForcedLogUtil.log_2(this.f_commonStrings.f_NOT_IMPLEMENTED, this)
    }
    initMenu_0() {
        this.close_0()
        this.open_0()
    }
    open_0() {
        BasicMotionGesturesHandler.getInstance_0().addListenerInterface_1(this.getMenuInputProcessor_0())
        GameKeyEventHandler.getInstance_0().addListener_1(this.getMenuInputProcessor_0())
    }
    close_0() {
        BasicMotionGesturesHandler.getInstance_0().removeListener_1(this.getMenuInputProcessor_0())
        GameKeyEventHandler.getInstance_0().removeListener_1(this.getMenuInputProcessor_0())
    }
    getSourceId_0() {
        return StartCanvas.f_id
    }
    keyPressed_1(l_keyCode) {
        this.keyPressedByDevice_2(l_keyCode, 0)
    }
    keyReleased_1(l_keyCode) {
        this.keyReleasedByDevice_2(l_keyCode, 0)
    }
    keyRepeated_1(l_keyCode) {
        this.keyRepeatedByDevice_2(l_keyCode, 0)
    }
    keyPressedByDevice_2(l_keyCode, l_deviceId) {
        this.addGameKeyEvent_2(l_keyCode, false)
    }
    keyReleasedByDevice_2(l_keyCode, l_deviceId) {
        this.removeGameKeyEvent_2(l_keyCode, false)
    }
    keyRepeatedByDevice_2(l_keyCode, l_deviceId) {
        if (this.f_isSingleKeyRepeatableProcessing) {
            this.addGameKeyEvent_2(l_keyCode, true)
        }
    }
    addGameKeyEvent_2(l_keyCode, l_repeated) {
        try {
            l_gameKey := this.f_inputToGameKeyMapping.getInstanceForCanvas_2(this, l_keyCode)
            if ((!JR.eq(l_gameKey, this.f_NONE))) {
                l_gameKeyEvent := this.f_gameKeyEventFactory.getInstanceForInput_2(this, l_gameKey)
                DownGameKeyEventHandler.getInstance_0().fireEvent_1(l_gameKeyEvent)
            } else {
                this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_gameInputStrings.f_NO_KEY).appendint_1(l_keyCode).toString_0(), this, this.f_gameInputStrings.f_ADD_KEY_EVENT)
            }
        } catch Any as jcaughtN101805e {
            jcaughtN101805 := JR.caught(jcaughtN101805e)
            if (JR.instanceOf(jcaughtN101805, "Exception")) {
                l_e := jcaughtN101805
            this.f_logUtil.put_4("Key Event Error", this, this.f_gameInputStrings.f_ADD_KEY_EVENT, l_e)
            } else {
                throw jcaughtN101805
            }
        }
    }
    removeGameKeyEvent_2(l_keyCode, l_repeated) {
        try {
            l_gameKey := this.f_inputToGameKeyMapping.getInstanceForCanvas_2(this, l_keyCode)
            if ((!JR.eq(l_gameKey, this.f_NONE))) {
                l_gameKeyEvent := this.f_gameKeyEventFactory.getInstanceForInput_2(this, l_gameKey)
                UpGameKeyEventHandler.getInstance_0().fireEvent_1(l_gameKeyEvent)
            } else {
                this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_gameInputStrings.f_NO_KEY).appendint_1(l_keyCode).toString_0(), this, this.f_gameInputStrings.f_REMOVE_KEY_EVENT)
            }
        } catch Any as jcaughtN102292e {
            jcaughtN102292 := JR.caught(jcaughtN102292e)
            if (JR.instanceOf(jcaughtN102292, "Exception")) {
                l_e := jcaughtN102292
            this.f_logUtil.put_4("Key Event Error", this, this.f_gameInputStrings.f_REMOVE_KEY_EVENT, l_e)
            } else {
                throw jcaughtN102292
            }
        }
    }
    pause_0() {
        this.close_0()
        this.setPaused_1(true)
    }
    unPause_0() {
        this.open_0()
        this.setPaused_1(false)
    }
    isPausable_0() {
        if ((JR.eq(CurrentDisplayableFactory.getInstance_0().getUsedRunnable_0(), NullWaitGameRunnable.getInstance_0()))) {
            return true
        } else {
            return false
        }
    }
    isGameOver_0() {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_commonStrings.f_NOT_IMPLEMENTED).append_1(" since not a game").toString_0(), this, "isGameOver")
        return false
    }
    setLoadStateHashtable_1(l_hashtable) {
        this.f_logUtil.putF_3("Trying to continue a demo lol - only continue a game canvas not the demo", this, "setLoadStateHashtable")
    }
    getLoadStateHashtable_0() {
        this.f_logUtil.putF_3("Trying to continue a demo lol - only continue a game canvas not the demo", this, "getLoadStateHashtable")
        return this.f_stdUtil.f_NULL_TABLE
    }
    getCurrentStateHashtable_0() {
        this.f_logUtil.putF_3("Trying to save the AI lol", this, "getCurrentStateHashtable")
        return this.f_stdUtil.f_NULL_TABLE
    }
    setHighScoreSubmitted_1(l_isNotUsed) {
    }
    paint_1(l_graphics) {
        this.f_paintableInterface.paint_1(l_graphics)
        this.f_paintedSpecialAnimationInterface.paintXY_3(l_graphics, 0, 0)
        this.f_highScoresPaintable.paint_1(l_graphics)
        this.getBasicGameDemoPaintable_0().paint_1(l_graphics)
        this.f_overlayPaintable.paint_1(l_graphics)
        this.f_progressPaintable.paint_1(l_graphics)
    }
    paintThreed_1(l_graphics) {
        this.f_paintableInterface.paintThreed_1(l_graphics)
        this.f_paintedSpecialAnimationInterface.paintThreedXYZ_4(l_graphics, 0, 0, 0)
    }
    processGameOver_0() {
        this.f_logUtil.putF_3("Not Implemented since not a game", this, "setGameOver")
    }
    demoStateChange_0() {
        l_newState := JR.i32(this.f_state + 1)
        if ((l_newState > 2)) {
            l_newState := 0
        } else if ((l_newState == 2)) {
            if ((!this.f_highScoresHelper.isAnyHighScores_0())) {
                l_newState := 0
            } else {
                l_highScores := this.f_highScoresHelper.getNextHighScores_0()
                if ((JR.eq(l_highScores, NullHighScoresSingletonFactory.getInstance_0()))) {
                    l_newState := 0
                } else {
                    this.getRealHighScoresPaintable_0().setHighScores_1(l_highScores)
                }
            }
        }
        this.setState_1(l_newState)
        this.updateDemoState_0()
    }
    updateDemoState_0() {
        PreLogUtil.put_3(SmallIntegerSingletonFactory.getInstance_0().createInstance_1(this.f_state).toString_0(), this, this.f_SET_STATE)
        this.getBasicGameDemoPaintable_0().setState_1(this.f_state)
        if ((this.f_state == 0)) {
            this.f_highScoresPaintable := NullPaintable.getInstance_0()
            this.f_paintedSpecialAnimationInterface := this.getSpecialAnimationInterface_0()
            this.getSpecialAnimationInterface_0().reset_0()
        } else if ((this.f_state == 1)) {
            this.f_paintedSpecialAnimationInterface := SpecialAnimation.getInstance_0()
        } else if ((this.f_state == 2)) {
            this.f_highScoresPaintable := this.getRealHighScoresPaintable_0()
        }
        l_gameAdState := this.f_gameAdStateFactory.getCurrentInstance_0()
        l_gameAdState.processPageAdState_0()
    }
    getNextRandom_0() {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    createGameLayerManager_1(l_randomValue) {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    createRunnable_1(l_randomLevel) {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    createCanvas_0() {
        this.f_highScoresPaintable := NullPaintable.getInstance_0()
        l_randomLevel := this.getNextRandom_0()
    }
    start_0() {
    }
    preDemoProcess_0() {
        this.f_overlayPaintable.update_0()
    }
    process_0() {
        this.getMenuInputProcessor_0().processInputList_0()
        this.preDemoProcess_0()
        if ((this.f_state == 0)) {
            l_indexedAnimationBehavior := this.getSpecialAnimationInterface_0().getAnimationBehavior_0()
            if ((l_indexedAnimationBehavior.f_loopIndex < 1)) {
                this.f_timeDelayHelper.setStartTimeTNT_0()
            }
            l_demoGameMidlet := this.getCustomCommandListener_0()
        }
    }
    startDemoGame_0() {
    }
    processGame_0() {
        this.f_gameRunnable.run_0()
        this.f_specialAnimationInterface.nextFrame_0()
        this.process_0()
    }
    run_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START_RUNNABLE, this, this.f_commonStrings.f_RUN)
        try {
            l_progressCanvas := ProgressCanvasFactory.getInstance_0()
            l_progressCanvas.addNormalPortion_2(50, "Demo Thread")
            this.setCurrentThread_0()
            this.setRunning_1(true)
            if (this.f_features.isFeature_1(MainFeatureFactory.getInstance_0().f_LOAD_ONDEMAND)) {
                l_progressCanvas.end_0()
            } else {
                l_progressCanvas.addNormalPortion_2(50, "Demo Thread Running")
            }
            this.f_fullScreenUtil.initOnRun_2(this, this.getCustomCommandListener_0())
            this.initMenu_0()
            this.initPostPaint_0()
            this.updateDemoState_0()
            if (this.f_features.isDefault_1(this.f_openGLFeatureFactory.f_OPENGL_AS_GAME_THREAD)) {
                OpenGLThreadUtil.getInstance_0().onResume_0()
            }
            if ((this.f_features.isDefault_1(this.f_openGLFeatureFactory.f_OPENGL_AS_GAME_THREAD) || J2MEUtil.isHTML_0())) {
            } else {
                while (this.isRunning_0()) {
                    this.f_loopTimeHelper.setStartTimeTNT_0()
                    this.processGame_0()
                    this.processLoopSleep_0()
                }
                this.end_0()
            }
        } catch Any as jcaughtN106048e {
            jcaughtN106048 := JR.caught(jcaughtN106048e)
            if (JR.instanceOf(jcaughtN106048, "Exception")) {
                l_e := jcaughtN106048
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN106048
            }
        }
        this.f_logUtil.putF_3(this.f_commonStrings.f_END_RUNNABLE, this, this.f_commonStrings.f_RUN)
    }
    setRunning_1(l_running) {
        super.setRunning_1(l_running)
        try {
            if ((((this.f_features.isDefault_1(this.f_openGLFeatureFactory.f_OPENGL) || J2MEUtil.isHTML_0())) && (!l_running))) {
                l_currentDisplayableFactory := CurrentDisplayableFactory.getInstance_0()
                l_currentDisplayableFactory.clearRunnable_0()
                this.end_0()
            }
        } catch Any as jcaughtN106875e {
            jcaughtN106875 := JR.caught(jcaughtN106875e)
            if (JR.instanceOf(jcaughtN106875, "Exception")) {
                l_e := jcaughtN106875
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_SET_RUNNING, l_e)
            } else {
                throw jcaughtN106875
            }
        }
    }
    end_0() {
        l_progressCanvas := ProgressCanvasFactory.getInstance_0()
        this.f_baseGameStatistics.add_1(StringMaker().jinit_StringMaker_0().append_1(StartCanvas.f_BOT_GAME_STATS).append_1(this.f_baseGameStatistics.toString_0()).append_1(CommonSeps.getInstance_0().f_NEW_LINE).toString_0())
        this.f_baseGameStatistics.init_0()
        if (this.f_features.isFeature_1(MainFeatureFactory.getInstance_0().f_LOAD_ONDEMAND)) {
            l_progressCanvas.start_0()
        }
        this.f_logUtil.putF_3("Demo End", this, this.f_commonStrings.f_RUN)
        this.close_0()
        DisplayChangeEventHandler.getInstance_0().removeListener_1(this)
    }
    setGameState_1(l_gameState) {
    }
    getGameState_0() {
        return this.f_gameStateFactory.f_PLAYING_GAME_STATE
    }
    getState_0() {
        return this.f_state
    }
    setState_1(l_state) {
        this.f_state := l_state
    }
    isHighScoreSubmitted_0() {
        this.f_logUtil.putF_3("Wow the AI got a high score!", this, "isHighScoreSubmitted")
        return false
    }
    getRealHighScoresPaintable_0() {
        return this.f_realHighScoresPaintable
    }
    setSpecialAnimationInterface_1(l_specialAnimationInterface) {
        l_specialAnimationInterface.setFrame_1(0)
        this.f_specialAnimationInterface := l_specialAnimationInterface
    }
    getSpecialAnimationInterface_0() {
        return this.f_specialAnimationInterface
    }
    setPaintableInterface_1(l_paintableInterface) {
        this.f_paintableInterface := l_paintableInterface
    }
    getPaintableInterface_0() {
        return this.f_paintableInterface
    }
    setDefaultPaintableInterface_1(l_defaultPaintableInterface) {
        this.f_defaultPaintableInterface := l_defaultPaintableInterface
    }
    getDefaultPaintableInterface_0() {
        return this.f_defaultPaintableInterface
    }
    getHighScoresFactoryInterface_0() {
        return this.f_highScoresFactoryInterface
    }
    setMenuInputProcessor_1(l_menuInputProcessor) {
        this.f_menuInputProcessor := l_menuInputProcessor
    }
    getMenuInputProcessor_0() {
        return this.f_menuInputProcessor
    }
    getMenuForm_0() {
        return this.f_menuForm
    }
    setMenuForm_1(l_menuForm) {
        this.f_menuForm := l_menuForm
    }
    isInitialized_0() {
        return this.f_initialized
    }
    getOverlayPaintable_0() {
        return this.f_overlayPaintable
    }
    setBasicGameDemoPaintable_1(l_basicGameDemoPaintable) {
        this.f_basicGameDemoPaintable := l_basicGameDemoPaintable
    }
    getBasicGameDemoPaintable_0() {
        return this.f_basicGameDemoPaintable
    }
    setTempWait_1(l_tempWait) {
        this.f_tempWait := l_tempWait
    }
    getTempWait_0() {
        return this.f_tempWait
    }
    isSingleThread_0() {
        return (OpenGLFeatureUtil.getInstance_0().isAnyThreed_0() || SWTUtil.f_isSWT)
    }
    isRunningInAnotherThread_0() {
        l_features := Features.getInstance_0()
        l_openGLFeatureFactory := OpenGLFeatureFactory.getInstance_0()
        if (l_features.isDefault_1(l_openGLFeatureFactory.f_OPENGL_AS_GAME_THREAD)) {
            return true
        } else {
            return this.isRunning_0()
        }
    }
    getGameInitializationInterfaceFactoryInterface_0() {
        return this.f_gameInitializationInterfaceFactoryInterface
    }
    getTitle_0() {
        return super.getTitle_0()
    }
    isPaused_0() {
        return super.isPaused_0()
    }
    getType_0() {
        return super.getType_0()
    }
}


