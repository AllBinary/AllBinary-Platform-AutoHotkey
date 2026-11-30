; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class DemoCanvas extends RunnableCanvas {
    static jinterfaces := " GameCanvasRunnableInterface MenuListener DisplayChangeEventListener DemoPaintableInterface "
    f_basicColorFactory := JNull
    f_myCommandsFactory := JNull
    f_gameAdStateFactory := JNull
    f_gameInputStrings := JNull
    f_gameStateFactory := JNull
    f_threadFactoryUtil := JNull
    f_formUtil := JNull
    f_fullscreenPaintable := JNull
    f_basicGameDemoPaintable := JNull
    f_specialAnimationInterface := JNull
    f_paintedSpecialAnimationInterface := JNull
    f_fullScreenUtil := JNull
    f_gameCanvas := JNull
    f_highScoresHelper := JNull
    f_realHighScoresPaintable := JNull
    f_highScoresPaintable := JNull
    f_state := 0
    f_canvasThread := JNull
    f_timeDelayHelper := JNull
    f_basicColor := JNull
    f_abeClientInformation := JNull
    f_highScoresFactoryInterface := JNull
    f_menuInputProcessor := JNull
    f_menuForm := JNull
    f_gameInitializationInterfaceFactoryInterface := JNull
    f_initialized := false
    f_demoGameRunnable := JNull
    f_defaultPaintableInterface := JNull
    f_paintableInterface := JNull
    f_overlayPaintable := JNull
    f_progressPaintable := JNull
    f_tempWait := 0
    f_inputToGameKeyMapping := JNull
    f_gameRunnable := JNull
    f_isSingleKeyRepeatableProcessing := false
    f_NONE := JNull
    f_gameKeyEventFactory := JNull
    f_lastKeyNotMapped := 0
    f_SET_STATE := JNull
    f_baseGameStatistics := JNull
    static f_id := 0
    static f_BOT_GAME_STATS := "Bot Game Statistics: "
    static f_TYPE := 3

    initFields_DemoCanvas() {
        this.f_basicColorFactory := BasicColorFactory.getInstance_0()
        this.f_myCommandsFactory := MyCommandsFactory.getInstance_0()
        this.f_gameAdStateFactory := GameAdStateFactory.getInstance_0()
        this.f_gameInputStrings := GameInputStrings.getInstance_0()
        this.f_gameStateFactory := GameStateFactory.getInstance_0()
        this.f_threadFactoryUtil := ThreadFactoryUtil.getInstance_0()
        this.f_formUtil := FormUtil.getInstance_0()
        this.f_fullscreenPaintable := FullScreenPaintableFactory.getInstance_0().f_paintable
        this.f_basicGameDemoPaintable := StatePaintableFactory.getInstance_0()
        this.f_specialAnimationInterface := SpecialAnimation.getInstance_0()
        this.f_paintedSpecialAnimationInterface := SpecialAnimation.getInstance_0()
        this.f_fullScreenUtil := FullScreenUtil.getInstance_0()
        this.f_gameCanvas := NullGameCanvas.getInstance_0()
        this.f_highScoresHelper := HighScoresHelper().jinit_HighScoresHelper_0()
        this.f_realHighScoresPaintable := HighScoresPaintable().jinit_HighScoresPaintable_0()
        this.f_highScoresPaintable := NullPaintable.getInstance_0()
        this.f_state := 0
        this.f_canvasThread := NullThread.f_NULL_THREAD
        this.f_timeDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(6000)
        this.f_basicColor := this.f_basicColorFactory.f_RED
        this.f_menuInputProcessor := NoMenuInputProcessor.getInstance_0()
        this.f_menuForm := ScrollSelectionForm.getNullScrollSelectionForm_0()
        this.f_defaultPaintableInterface := NullPaintable.getInstance_0()
        this.f_paintableInterface := NullPaintable.getInstance_0()
        this.f_progressPaintable := ProgressCanvasFactory.getLazyInstance_0()
        this.f_tempWait := NullWaitGameRunnable.getInstance_0().f_WAIT
        this.f_inputToGameKeyMapping := PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0()
        this.f_gameRunnable := NullWaitGameRunnable.getInstance_0()
        this.f_isSingleKeyRepeatableProcessing := Features.getInstance_0().isFeature_1(InputFeatureFactory.getInstance_0().f_SINGLE_KEY_REPEAT_PRESS)
        this.f_NONE := GameKeyFactory.getInstance_0().f_NONE
        this.f_gameKeyEventFactory := GameKeyEventFactory.getInstance_0()
        this.f_lastKeyNotMapped := JR.i32(-(1))
        this.f_SET_STATE := "setState"
        this.f_baseGameStatistics := GameStatisticsFactory.getInstance_0()
    }
    jinit_DemoCanvas_7(l_abeClientInformation, l_commandListener, l_highScoresFactoryInterface, l_paintable, l_overlayPaintable, l_gameInitializationInterfaceFactoryInterface, l_isContinue) {
        this.jinit_RunnableCanvas_3(l_commandListener, CurrentDisplayableFactory.getInstance_0().f_DEFAULT_CHILD_NAME_LIST, true)
        this.initFields_DemoCanvas()
        this.f_abeClientInformation := l_abeClientInformation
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
        this.f_demoGameRunnable := DemoGameStartupRunnable().jinit_DemoGameStartupRunnable_1(this)
        DisplayChangeEventHandler.getInstance_0().addListenerInterface_1(this)
        return this
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onDisplayChangeEvent_1(l_displayChangeEvent) {
        try {
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_commonLabels.f_START_LABEL).append_1(this.f_displayInfo.toString_0()).toString_0(), this, this.f_canvasStrings.f_ON_DISPLAY_CHANGE_EVENT)
            l_scrollSelectionForm := this.getMenuForm_0()
            if ((l_scrollSelectionForm != JNull)) {
                l_formType := FormTypeFactory.getInstance_0().getFormType_0()
                l_rectangle := this.f_formUtil.createFormRectangle_0()
                l_scrollSelectionForm.init_2(l_rectangle, l_formType)
            }
            this.f_overlayPaintable.init_0()
        } catch Any as jcaughtN104494e {
            jcaughtN104494 := JR.caught(jcaughtN104494e)
            if (JR.instanceOf(jcaughtN104494, "Exception")) {
                l_e := jcaughtN104494
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_canvasStrings.f_ON_DISPLAY_CHANGE_EVENT, l_e)
            } else {
                throw jcaughtN104494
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
            } catch Any as jcaughtN105525e {
                jcaughtN105525 := JR.caught(jcaughtN105525e)
                if (JR.instanceOf(jcaughtN105525, "Exception")) {
                    l_e := jcaughtN105525
                } else {
                    throw jcaughtN105525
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
        jforN106233 := true
        while ((jforN106233 ? (jforN106233 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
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
        l_commandTextItemArrayFactory := DemoLimitedCommandTextItemArrayFactory.getInstance_0().getCommandTextItemArrayFactory_0()
        l_items := l_commandTextItemArrayFactory.getInstance_3(this.getCommandStack_0(), this.f_basicColorFactory.f_BLACK, this.f_basicColorFactory.f_WHITE)
        l_formType := FormTypeFactory.getInstance_0().getFormType_0()
        l_rectangle := this.f_formUtil.createFormRectangle_0()
        PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(this.f_commonLabels.f_START_LABEL).append_1(this.f_displayInfo.toString_0()).toString_0(), this, "initMenu")
        l_scrollSelectionForm := CommandCurrentSelectionFormFactory.getInstance_8(StringUtil.getInstance_0().f_EMPTY_STRING, l_items, l_rectangle, l_formType, 15, true, this.f_basicColorFactory.f_BLACK, this.f_basicColorFactory.f_WHITE)
        this.setMenuForm_1(l_scrollSelectionForm)
        l_formType2 := FormTypeFactory.getInstance_0().getFormType_0()
        l_rectangle2 := this.f_formUtil.createFormRectangle_0()
        l_scrollSelectionForm.init_2(l_rectangle2, l_formType2)
        if ((!JR.eq(this.getMenuForm_0(), ScrollSelectionFormNoneFactory.getInstance_0()))) {
            this.setMenuInputProcessor_1(CommandFormInputProcessor().jinit_CommandFormInputProcessor_4(BasicArrayListD().jinit_BasicArrayListD_0(), JR.i32(-(1)), this, this.getMenuForm_0()))
        }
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
        return DemoCanvas.f_id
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
                if ((this.f_lastKeyNotMapped != l_keyCode)) {
                    this.f_lastKeyNotMapped := l_keyCode
                    this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_gameInputStrings.f_NO_KEY).appendint_1(l_keyCode).toString_0(), this, this.f_gameInputStrings.f_ADD_KEY_EVENT)
                }
            }
        } catch Any as jcaughtN108712e {
            jcaughtN108712 := JR.caught(jcaughtN108712e)
            if (JR.instanceOf(jcaughtN108712, "Exception")) {
                l_e := jcaughtN108712
            this.f_logUtil.put_4("Key Event Error", this, this.f_gameInputStrings.f_ADD_KEY_EVENT, l_e)
            } else {
                throw jcaughtN108712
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
        } catch Any as jcaughtN109262e {
            jcaughtN109262 := JR.caught(jcaughtN109262e)
            if (JR.instanceOf(jcaughtN109262, "Exception")) {
                l_e := jcaughtN109262
            this.f_logUtil.put_4("Key Event Error", this, this.f_gameInputStrings.f_REMOVE_KEY_EVENT, l_e)
            } else {
                throw jcaughtN109262
            }
        }
    }
    pause_0() {
        this.close_0()
        this.setPaused_1(true)
        this.f_gameRunnable := NullWaitGameRunnable.getInstance_0()
        this.f_gameCanvas.pause_0()
    }
    unPause_0() {
        this.open_0()
        this.f_gameCanvas.unPause_0()
        this.f_gameRunnable := this.f_gameCanvas.f_gameRunnable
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
        this.f_fullscreenPaintable.paint_1(l_graphics)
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
            if (((!this.f_demoGameRunnable.isRunning_0()) && this.f_gameCanvas.isInitialized_0())) {
                this.getSpecialAnimationInterface_0().reset_0()
            }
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
    create_0() {
        PreLogUtil.put_3(this.f_commonStrings.f_START, this, "create")
        this.f_highScoresPaintable := NullPaintable.getInstance_0()
        l_randomLevel := this.getNextRandom_0()
        this.f_gameCanvas := this.createRunnable_1(l_randomLevel)
        this.f_basicColor := this.f_gameCanvas.getLayerManager_0().getForegroundBasicColor_0()
        this.getRealHighScoresPaintable_0().setBasicColorP_1(this.f_basicColor)
        this.f_gameCanvas.setGameCanvasStartListener_1(this)
        l_gameInfo := this.f_gameCanvas.getLayerManager_0().getGameInfo_0()
        this.getHighScoresFactoryInterface_0().fetchHighScores_2(l_gameInfo, this.f_highScoresHelper)
    }
    start_0() {
        l_gameCanvas := this.f_gameCanvas
        PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1("Game Thread in DemoCanvas: ").append_1(this.f_stringUtil.toString_1(l_gameCanvas)).toString_0(), this, this.f_commonStrings.f_START)
        this.f_canvasThread := this.f_threadFactoryUtil.getInstanceGameCanvasRunnable_1(l_gameCanvas)
        this.f_gameCanvas.setThread_1(this.f_canvasThread)
        this.f_threadFactoryUtil.start_1(this.f_canvasThread)
        if ((this.getWait_0() == NullWaitGameRunnable.getInstance_0().f_WAIT)) {
            this.setWait_1(this.getTempWait_0())
        }
    }
    preDemoProcess_0() {
        if (((!this.f_gameCanvas.isInitialized_0()) || (JR.eq(this.f_gameCanvas.getTitle_0(), NullGameCanvas.f_NO_GAME)))) {
            if (AllBinaryMediaManager.update_0()) {
                if ((!PrimaryPlayerQueueFactory.getInstance_0().process_0())) {
                    SecondaryPlayerQueueFactory.getInstance_0().process_0()
                }
            }
        }
        this.f_overlayPaintable.update_0()
    }
    process_0() {
        super.process_0()
        this.getMenuInputProcessor_0().processInputList_0()
        this.preDemoProcess_0()
        if ((this.f_state == 0)) {
            l_indexedAnimationBehavior := (this.getSpecialAnimationInterface_0().getAnimationBehavior_0())
            if ((l_indexedAnimationBehavior.f_loopIndex < 1)) {
                this.f_timeDelayHelper.setStartTimeTNT_0()
            }
            l_demoGameMidlet := this.getCustomCommandListener_0()
            if (((!JR.eq(this.f_gameCanvas, NullGameCanvas.getInstance_0())) && this.f_gameCanvas.isGameOver_0())) {
                this.stopGameDemo_0()
                l_randomLevel := this.getNextRandom_0()
                l_gameInfo := this.f_gameCanvas.getLayerManager_0().getGameInfo_0()
                l_gameInfo.setCurrentLevel_1(l_randomLevel)
                this.f_gameCanvas.setGameOver_1(false)
                this.start_0()
            } else if (((JR.eq(this.f_gameCanvas, NullGameCanvas.getInstance_0())) && l_demoGameMidlet.isReady_0())) {
                if ((!this.f_demoGameRunnable.isRunning_0())) {
                    this.startDemoGame_0()
                    this.f_demoGameRunnable.setRunning_1(true)
                    l_thread := this.f_threadFactoryUtil.getInstanceForRunnable_1(this.f_demoGameRunnable)
                    this.f_demoGameRunnable.setThread_1(l_thread)
                    this.f_threadFactoryUtil.start_1(l_thread)
                }
            }
        }
    }
    startDemoGame_0() {
        DemoCanvasProgressUtil.showProgress_1(this)
    }
    stopGameDemo_0() {
        if ((!JR.eq(this.f_gameCanvas, NullGameCanvas.getInstance_0()))) {
            this.f_logUtil.putF_3("Set Running False", this, "stopGameDemo")
            this.f_gameCanvas.setRunning_1(false)
        }
        ThreadUtil.getInstance_0().join_1(this.f_canvasThread)
    }
    showGamePaintable_0() {
        l_METHOD_NAME := "showGamePaintable"
        PreLogUtil.put_3(this.f_commonStrings.f_START, this, l_METHOD_NAME)
        l_isDefault := J2MEUtil.isHTML_0()
        if ((((!JR.eq(this.f_gameCanvas, NullGameCanvas.getInstance_0())) && (((this.f_gameCanvas.isRunning_0() || l_isDefault) || SWTUtil.f_isSWT))) && (!((JR.eq(this.f_gameCanvas.getType_0(), NullGameCanvas.f_TYPE)))))) {
            this.f_gameRunnable := this.f_gameCanvas.f_gameRunnable
            PreLogUtil.put_3("Showing Game", this, l_METHOD_NAME)
            this.setPaintableInterface_1(this.f_gameCanvas)
        } else {
            this.f_gameRunnable := NullWaitGameRunnable.getInstance_0()
            PreLogUtil.put_3("Not Showing Game", this, l_METHOD_NAME)
            this.setPaintableInterface_1(this.getDefaultPaintableInterface_0())
        }
    }
    isReadyForStateChange_0() {
        return ((!this.f_demoGameRunnable.isRunning_0()) && this.f_gameCanvas.isInitialized_0())
    }
    processGame_0() {
        this.f_gameRunnable.run_0()
        if (((!this.f_specialAnimationInterface.isComplete_0()) && this.isReadyForStateChange_0())) {
            this.f_specialAnimationInterface.nextFrame_0()
        }
        if ((this.f_timeDelayHelper.isTimeTNT_0() && this.isReadyForStateChange_0())) {
            this.demoStateChange_0()
        } else {
            this.process_0()
        }
    }
    run_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START_RUNNABLE, this, this.f_commonStrings.f_RUN)
        try {
            l_progressCanvas := ProgressCanvasFactory.getInstance_0()
            l_features := Features.getInstance_0()
            l_openGLFeatureFactory := OpenGLFeatureFactory.getInstance_0()
            l_progressCanvas.addNormalPortion_2(50, "Demo Thread")
            this.setCurrentThread_0()
            this.setRunning_1(true)
            if (l_features.isFeature_1(MainFeatureFactory.getInstance_0().f_LOAD_ONDEMAND)) {
                l_progressCanvas.end_0()
            } else {
                l_progressCanvas.addNormalPortion_2(50, "Demo Thread Running")
            }
            this.f_fullScreenUtil.initOnRun_2(this, this.getCustomCommandListener_0())
            this.initMenu_0()
            this.initPostPaint_0()
            this.updateDemoState_0()
            if (l_features.isDefault_1(l_openGLFeatureFactory.f_OPENGL_AS_GAME_THREAD)) {
                while (((JR.eq(this.f_gameCanvas, NullGameCanvas.getInstance_0())) || (!this.f_gameCanvas.isInitialized_0()))) {
                    this.f_loopTimeHelper.setStartTimeTNT_0()
                    this.processGame_0()
                    this.processLoopSleep_0()
                }
                l_demoGameRunnable := DemoGameRunnable().jinit_DemoGameRunnable_1(this)
                l_currentDisplayableFactory := CurrentDisplayableFactory.getInstance_0()
                l_currentDisplayableFactory.setRunnable_1(l_demoGameRunnable)
                l_currentDisplayableFactory.setMyCanvas_1(this)
                OpenGLThreadUtil.getInstance_0().onResume_0()
            }
            if ((l_features.isDefault_1(l_openGLFeatureFactory.f_OPENGL_AS_GAME_THREAD) || J2MEUtil.isHTML_0())) {
                l_demoGameRunnable := DemoGameRunnable().jinit_DemoGameRunnable_1(this)
                l_currentDisplayableFactory := CurrentDisplayableFactory.getInstance_0()
                l_currentDisplayableFactory.setRunnable_1(l_demoGameRunnable)
                l_currentDisplayableFactory.setMyCanvas_1(this)
            } else {
                while (this.isRunning_0()) {
                    this.run3_0()
                }
                this.end_0()
            }
        } catch Any as jcaughtN115663e {
            jcaughtN115663 := JR.caught(jcaughtN115663e)
            if (JR.instanceOf(jcaughtN115663, "Exception")) {
                l_e := jcaughtN115663
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN115663
            }
        }
        this.f_logUtil.putF_3(this.f_commonStrings.f_END_RUNNABLE, this, this.f_commonStrings.f_RUN)
    }
    run3_0() {
        this.f_loopTimeHelper.setStartTimeTNT_0()
        this.processGame_0()
        this.processLoopSleep_0()
    }
    setRunning_1(l_running) {
        super.setRunning_1(l_running)
        try {
            l_features := Features.getInstance_0()
            l_openGLFeatureFactory := OpenGLFeatureFactory.getInstance_0()
            if (l_running) {
            } else {
                if ((((l_features.isDefault_1(l_openGLFeatureFactory.f_OPENGL) || J2MEUtil.isHTML_0())) || SWTUtil.f_isSWT)) {
                    l_currentDisplayableFactory := CurrentDisplayableFactory.getInstance_0()
                    l_currentDisplayableFactory.clearRunnable_0()
                    this.end_0()
                }
            }
        } catch Any as jcaughtN117090e {
            jcaughtN117090 := JR.caught(jcaughtN117090e)
            if (JR.instanceOf(jcaughtN117090, "Exception")) {
                l_e := jcaughtN117090
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_SET_RUNNING, l_e)
            } else {
                throw jcaughtN117090
            }
        }
    }
    end_0() {
        l_progressCanvas := ProgressCanvasFactory.getInstance_0()
        l_features := Features.getInstance_0()
        this.f_baseGameStatistics.add_1(StringMaker().jinit_StringMaker_0().append_1(DemoCanvas.f_BOT_GAME_STATS).append_1(this.f_baseGameStatistics.toString_0()).append_1(CommonSeps.getInstance_0().f_NEW_LINE).toString_0())
        this.f_baseGameStatistics.init_0()
        if (l_features.isFeature_1(MainFeatureFactory.getInstance_0().f_LOAD_ONDEMAND)) {
            l_progressCanvas.start_0()
        }
        this.f_logUtil.putF_3("Demo End", this, this.f_commonStrings.f_RUN)
        this.close_0()
        DisplayChangeEventHandler.getInstance_0().removeListener_1(this)
        this.stopGameDemo_0()
    }
    setGameState_1(l_gameState) {
    }
    getGameState_0() {
        return this.f_gameStateFactory.f_PLAYING_GAME_STATE
    }
    getGameCanvasRunnableInterface_0() {
        return this.f_gameCanvas
    }
    isDemoLoading_0() {
        l_gameCanvas := this.f_gameCanvas
        if ((JR.eq(l_gameCanvas, NullGameCanvas.getInstance_0()))) {
            return true
        } else if (l_gameCanvas.isInitialized_0()) {
            return false
        }
        return true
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
    getType_0() {
        return DemoCanvas.f_TYPE
    }
    getTitle_0() {
        return super.getTitle_0()
    }
    isPaused_0() {
        return super.isPaused_0()
    }
}


