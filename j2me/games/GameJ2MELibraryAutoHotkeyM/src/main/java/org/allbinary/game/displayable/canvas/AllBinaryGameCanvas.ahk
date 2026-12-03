; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class AllBinaryGameCanvas extends RunnableCanvas {
    static jinterfaces := " AllBinaryGameCanvasInterface GameCanvasRunnableInterface MenuListener IntermissionCompositeInterface IntermissionEnableListenerInterface PopupMenuInterface DisplayChangeEventListener UpdateMyFontInterface "
    f_basicColorFactory := JNull
    f_basicSetColorUtil := JNull
    f_touchFeatureFactory := JNull
    f_openGLFeatureFactory := JNull
    f_touchButtonFactory := JNull
    f_gameAdStateFactory := JNull
    f_gameStrings := JNull
    f_gameInputStrings := JNull
    f_gameStateFactory := JNull
    f_gameTickTimeDelayHelper := JNull
    f_gameTickDisplayInfoSingleton := JNull
    f_gameRunnable := JNull
    f_gamePauseRunnable := JNull
    f_formUtil := JNull
    f_myFormUtil := JNull
    f_updateMyFontProcessor := JNull
    f_myFontProcessor := JNull
    f_gameSpecificPaintable := JNull
    f_sensorGameUpdateProcessor := JNull
    f_endGameInfo := JNull
    f_startIntermissionInterface := JNull
    f_endLevelIntermissionInterface := JNull
    f_gameLayerManager := JNull
    f_gameState := JNull
    f_gameOver := false
    f_initialized := false
    f_gameStateTimeHelper := JNull
    f_highScoresHelper := JNull
    f_highScoreSubmitted := false
    f_realHighScoresPaintable := JNull
    f_highScoresPaintable := JNull
    f_localPlayerGameInputList := JNull
    f_isCheating := false
    f_hashtable := JNull
    f_isSingleKeyRepeatableProcessing := false
    f_gameInitializationInterfaceFactoryInterface := JNull
    f_touchButtonsPaintable := JNull
    f_touchPaintable := JNull
    f_cheatProcessor := JNull
    f_gameInputProcessor := JNull
    f_endGameProcessor := JNull
    f_realEndGameProcessor := JNull
    f_startIntermissionProcessor := JNull
    f_realStartIntermissionProcessor := JNull
    f_endGamePaintable := JNull
    f_endGameStatePaintable := JNull
    f_nonBotPaintable := JNull
    f_intermissionPaintable := JNull
    f_startIntermissionPaintable := JNull
    f_mainStateProcessor := JNull
    f_processGameProcessor := JNull
    f_highScoresFactoryInterface := JNull
    f_startLevel := 0
    f_mainMenuInputProcessor := JNull
    f_popupMenuInputProcessor := JNull
    f_menuInputProcessor := JNull
    f_menuForm := JNull
    f_formPaintable := JNull
    f_openMenuPaintable := JNull
    f_menuPaintable := JNull
    f_currentTouchInputFactory := JNull
    f_colorFillPaintable := JNull
    f_baseGameStatistics := JNull
    f_primaryPlayerQueue := JNull
    f_secondaryPlayerQueue := JNull
    f_BUILD_GAME := JNull
    f_gameTypeFactory := JNull
    f_screenCapture := JNull
    f_basicMotionGesturesHandler := JNull
    f_gameKeyEventHandler := JNull
    f_gameBehavior := JNull
    f_menuBehavior := JNull
    f_progressPaintable := JNull
    f_fontHeightP := 0
    f_gameCanvasStartListener := JNull
    f_rawGameInputProcessor := JNull
    f_rawInputProcessor := JNull
    f_inputProcessor := JNull
    f_YIELD_SLEEP := 0
    static f_id := 0
    static f_TYPE := 2

    initFields_AllBinaryGameCanvas() {
        this.f_basicColorFactory := BasicColorFactory.getInstance_0()
        this.f_basicSetColorUtil := BasicColorSetUtil.getInstance_0()
        this.f_touchFeatureFactory := TouchFeatureFactory.getInstance_0()
        this.f_openGLFeatureFactory := OpenGLFeatureFactory.getInstance_0()
        this.f_touchButtonFactory := TouchButtonFactory.getInstance_0()
        this.f_gameAdStateFactory := GameAdStateFactory.getInstance_0()
        this.f_gameStrings := GameStrings.getInstance_0()
        this.f_gameInputStrings := GameInputStrings.getInstance_0()
        this.f_gameStateFactory := GameStateFactory.getInstance_0()
        this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory.getInstance_0()
        this.f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton.getInstance_0()
        this.f_gameRunnable := GameCanvasRunnable().jinit_GameCanvasRunnable_1(this)
        this.f_gamePauseRunnable := GameCanvasPauseRunnable().jinit_GameCanvasPauseRunnable_1(this)
        this.f_formUtil := FormUtil.getInstance_0()
        this.f_myFormUtil := MyFormUtil.getInstance_0()
        this.f_updateMyFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_myFontProcessor := this.f_updateMyFontProcessor
        this.f_gameSpecificPaintable := NullPaintable.getInstance_0()
        this.f_sensorGameUpdateProcessor := SingleSensorGameUpdateProcessor().jinit_SingleSensorGameUpdateProcessor_0()
        this.f_endGameInfo := EndGameInfo().jinit_EndGameInfo_0()
        this.f_startIntermissionInterface := Intermission().jinit_Intermission_0()
        this.f_endLevelIntermissionInterface := Intermission().jinit_Intermission_0()
        this.f_gameLayerManager := AllBinaryGameLayerManager.getNullInstance_0()
        this.f_gameState := this.f_gameStateFactory.f_NO_GAME_STATE
        this.f_gameStateTimeHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(0)
        this.f_realHighScoresPaintable := HighScoresPaintable().jinit_HighScoresPaintable_0()
        this.f_highScoresPaintable := NullPaintable.getInstance_0()
        this.f_localPlayerGameInputList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_hashtable := this.f_stdUtil.f_NULL_TABLE
        this.f_gameInitializationInterfaceFactoryInterface := BasicBuildGameInitializerFactory.f_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY
        this.f_touchButtonsPaintable := NullPaintable.getInstance_0()
        this.f_touchPaintable := NullPaintable.getInstance_0()
        this.f_cheatProcessor := NoPlayerGameInput.getInstance_0()
        this.f_gameInputProcessor := Processor.getInstance_0()
        this.f_endGameProcessor := Processor.getInstance_0()
        this.f_realEndGameProcessor := Processor.getInstance_0()
        this.f_startIntermissionProcessor := Processor.getInstance_0()
        this.f_realStartIntermissionProcessor := Processor.getInstance_0()
        this.f_endGamePaintable := NullPaintable.getInstance_0()
        this.f_endGameStatePaintable := NullPaintable.getInstance_0()
        this.f_nonBotPaintable := NullPaintable.getInstance_0()
        this.f_intermissionPaintable := NullPaintable.getInstance_0()
        this.f_startIntermissionPaintable := NullInitUpdatePaintable.getInstance_0()
        this.f_mainStateProcessor := Processor.getInstance_0()
        this.f_processGameProcessor := Processor.getInstance_0()
        this.f_mainMenuInputProcessor := NoMenuInputProcessor.getInstance_0()
        this.f_popupMenuInputProcessor := NoMenuInputProcessor.getInstance_0()
        this.f_menuInputProcessor := NoMenuInputProcessor.getInstance_0()
        this.f_menuForm := ScrollSelectionForm.getNullScrollSelectionForm_0()
        this.f_formPaintable := NullPaintable.getInstance_0()
        this.f_openMenuPaintable := NullPaintable.getInstance_0()
        this.f_menuPaintable := NullPaintable.getInstance_0()
        this.f_currentTouchInputFactory := NoButtonsTouchInputFactory.getInstance_0()
        this.f_colorFillPaintable := ColorFillPaintableFactory.getInstance_0().getInstance_2(this.f_basicColorFactory.f_BLACK, true)
        this.f_baseGameStatistics := GameStatisticsFactory.getInstance_0()
        this.f_primaryPlayerQueue := PrimaryPlayerQueueFactory.getInstance_0()
        this.f_secondaryPlayerQueue := SecondaryPlayerQueueFactory.getInstance_0()
        this.f_BUILD_GAME := "buildGame"
        this.f_gameTypeFactory := GameTypeFactory.getInstance_0()
        this.f_screenCapture := ScreenCaptureFactory.getInstance_0()
        this.f_basicMotionGesturesHandler := BasicMotionGesturesHandler.getInstance_0()
        this.f_gameKeyEventHandler := GameKeyEventHandler.getInstance_0()
        this.f_progressPaintable := ProgressCanvasFactory.getLazyInstance_0()
        this.f_gameCanvasStartListener := NullDemoPaintable.f_NULL_DEMO_PAINTABLE
        this.f_rawGameInputProcessor := GameCanvasInputProcessor().jinit_GameCanvasInputProcessor_1(this)
        this.f_rawInputProcessor := FormInputProcessor().jinit_FormInputProcessor_1(this)
        this.f_inputProcessor := this.getRawGameInputProcessor_0()
        this.f_YIELD_SLEEP := 100
    }
    jinit_AllBinaryGameCanvas_5(l_commandListener, l_gameLayerManager, l_highScoresFactoryInterface, l_gameInitializationInterfaceFactoryInterface, l_buffered) {
        this.jinit_RunnableCanvas_3(l_commandListener, CanvasStrings.getInstance_0().f_EMPTY_CHILD_NAME_LIST, true)
        this.initFields_AllBinaryGameCanvas()
        this.f_highScoresHelper := l_highScoresFactoryInterface.createHighScoresHelper_0()
        this.f_gameInitializationInterfaceFactoryInterface := l_gameInitializationInterfaceFactoryInterface
        this.init_2(l_gameLayerManager, l_buffered)
        this.f_highScoresFactoryInterface := l_highScoresFactoryInterface
        if (((JR.eq(this.f_gameLayerManager.getGameInfo_0().getGameType_0(), this.f_gameTypeFactory.f_BOT)) || (JR.eq(this.f_gameLayerManager.getGameInfo_0().getGameType_0(), this.f_gameTypeFactory.f_NONE)))) {
            this.f_gameBehavior := DemoGameBehavior.getInstance_0()
            this.f_menuBehavior := BaseMenuBehavior.getInstance_0()
        } else {
            this.f_gameBehavior := BaseGameBehavior.getInstance_0()
            this.f_menuBehavior := this.getInGameMenuBehavior_0()
        }
        this.initPopupMenu_0()
        this.initMenu_0()
        this.initSpecialPaint_0()
        DisplayChangeEventHandler.getInstance_0().addListenerInterface_1(this)
        return this
    }
    updateMeasurement_1(l_graphics) {
        try {
            l_font := l_graphics.getFont_0()
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_commonStrings.f_START).append_1(this.f_canvasStrings.f_FD_WIDTH).appendint_1(MyFontProcessor.defaultCharWidth_1(l_font)).append_1(this.f_canvasStrings.f_FD_HEIGHT).appendint_1(l_font.getHeight_0()).toString_0(), this, this.f_canvasStrings.f_UPDATE_MEASUREMENT)
            this.f_fontHeightP := l_font.getHeight_0()
            this.f_myFormUtil.updateMeasurement_1(l_graphics)
            l_popupMenuRectangle := this.f_myFormUtil.getPopupMenuRectangle_0()
            l_basicPopupMenuPaintable := (this.getOpenMenuPaintable_0())
            l_basicPopupMenuPaintable.init_1(l_popupMenuRectangle)
            if ((!JR.eq(this.getPopupMenuInputProcessor_0(), NoMenuInputProcessor.getInstance_0()))) {
                l_popupMenuInputProcessor := (this.getPopupMenuInputProcessor_0())
                l_popupMenuInputProcessor.init_1(l_popupMenuRectangle)
            }
            this.f_myFontProcessor := MyFontProcessor.getInstance_0()
        } catch Any as jcaughtN108104e {
            jcaughtN108104 := JR.caught(jcaughtN108104e)
            if (JR.instanceOf(jcaughtN108104, "Exception")) {
                l_e := jcaughtN108104
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_canvasStrings.f_ON_DISPLAY_CHANGE_EVENT, l_e)
            } else {
                throw jcaughtN108104
            }
        }
    }
    getInGameMenuBehavior_0() {
        return InGameMenuBehavior.getInstance_0()
    }
    setCurrentThread_0() {
        if (J2MEUtil.isHTML_0()) {
            super.setCurrentThreadFake_0()
        } else {
            super.setCurrentThread_0()
        }
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onDisplayChangeEvent_1(l_displayChangeEvent) {
        try {
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_commonStrings.f_START).append_1(DisplayInfoSingleton.getInstance_0().toString_0()).toString_0(), this, this.f_canvasStrings.f_UPDATE_MEASUREMENT)
            this.f_myFontProcessor := this.f_updateMyFontProcessor
            this.f_menuBehavior.onDisplayChangeEvent_2(this, l_displayChangeEvent)
        } catch Any as jcaughtN109214e {
            jcaughtN109214 := JR.caught(jcaughtN109214e)
            if (JR.instanceOf(jcaughtN109214, "Exception")) {
                l_e := jcaughtN109214
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_canvasStrings.f_ON_DISPLAY_CHANGE_EVENT, l_e)
            } else {
                throw jcaughtN109214
            }
        }
    }
    updateMenuFromEvent_1(l_displayChangeEvent) {
        l_formType := FormTypeFactory.getInstance_0().getFormType_0()
        l_rectangle := this.f_formUtil.createFormRectangle_0()
        this.f_menuForm.init_2(l_rectangle, l_formType)
        if ((!JR.eq(this.f_currentTouchInputFactory, NoButtonsTouchInputFactory.getInstance_0()))) {
            this.f_touchButtonFactory.toggle_2(this.isPaused_0(), this.f_currentTouchInputFactory.getList_0())
        }
        this.f_myFontProcessor := this.f_updateMyFontProcessor
    }
    processSleep_0() {
        super.processSleep_0()
        if (AllBinaryMediaManager.update_0()) {
            if ((!this.f_primaryPlayerQueue.process_0())) {
                this.f_secondaryPlayerQueue.process_0()
            }
        }
        if ((this.f_menuInputProcessor.processInputList_0() != JR.i32(-(1)))) {
            this.f_runnableCanvasRefreshHelper.process_0()
        }
    }
    initPopupMenu_0() {
        if ((JR.eq(this.f_popupMenuInputProcessor, NoMenuInputProcessor.getInstance_0()))) {
            l_features := Features.getInstance_0()
            l_popupMenuRectangle := this.f_myFormUtil.getPopupMenuRectangle_0()
            if (l_features.isFeature_1(this.f_touchFeatureFactory.f_TOUCH_ENABLED)) {
                this.setOpenMenuPaintable_1(BasicPopupMenuPaintable().jinit_BasicPopupMenuPaintable_3(l_popupMenuRectangle, this.f_gameLayerManager.getBackgroundBasicColor_0(), this.f_gameLayerManager.getForegroundBasicColor_0()))
                this.setPopupMenuInputProcessor_1(PopupMenuInputProcessor().jinit_PopupMenuInputProcessor_4(BasicArrayListD().jinit_BasicArrayListD_0(), JR.i32(-(1)), this, l_popupMenuRectangle))
            }
        } else {
        }
    }
    initMenu_0() {
        try {
            this.f_menuBehavior.initMenu_1(this)
        } catch Any as jcaughtN110573e {
            jcaughtN110573 := JR.caught(jcaughtN110573e)
            if (JR.instanceOf(jcaughtN110573, "Exception")) {
                l_e := jcaughtN110573
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "initMenu", l_e)
            } else {
                throw jcaughtN110573
            }
        }
    }
    initMenu2_0() {
        this.closeMenu_0()
        l_formType := FormTypeFactory.getInstance_0().getFormType_0()
        l_gameLimitedCommandTextItemArrayFactory := GameLimitedCommandTextItemArrayFactory.getInstance_0()
        l_commandTextItemArrayFactory := l_gameLimitedCommandTextItemArrayFactory.getCommandTextItemArrayFactory_0()
        l_items := l_commandTextItemArrayFactory.getInstance_3(this.getCommandStack_0(), this.f_gameLayerManager.getBackgroundBasicColor_0(), this.f_gameLayerManager.getForegroundBasicColor_0())
        l_rectangle := this.f_formUtil.createFormRectangle_0()
        this.setMenuForm_1(CommandCurrentSelectionFormFactory.getInstance_8(StringUtil.getInstance_0().f_EMPTY_STRING, l_items, l_rectangle, l_formType, 25, false, this.f_gameLayerManager.getBackgroundBasicColor_0(), this.f_gameLayerManager.getForegroundBasicColor_0()))
        l_scrollSelectionForm := this.getMenuForm_0()
        l_features := Features.getInstance_0()
        if (l_features.isFeature_1(this.f_touchFeatureFactory.f_TOUCH_ENABLED)) {
            this.f_mainMenuInputProcessor := PopupCommandFormInputProcessor().jinit_PopupCommandFormInputProcessor_5(BasicArrayListD().jinit_BasicArrayListD_0(), JR.i32(-(1)), this, l_scrollSelectionForm, this.getPopupMenuInputProcessor_0())
        } else {
        }
        this.setMenuInputProcessor_1(this.getPopupMenuInputProcessor_0())
        if ((!JR.eq(l_scrollSelectionForm, ScrollSelectionFormNoneFactory.getInstance_0()))) {
            this.setFormPaintable_1(FormPaintable().jinit_FormPaintable_1(l_scrollSelectionForm))
        } else {
        }
        this.closeMenu_0()
    }
    updateMenu_0() {
        try {
            this.f_menuBehavior.updateMenu_1(this)
        } catch Any as jcaughtN111616e {
            jcaughtN111616 := JR.caught(jcaughtN111616e)
            if (JR.instanceOf(jcaughtN111616, "Exception")) {
                l_e := jcaughtN111616
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "initMenu", l_e)
            } else {
                throw jcaughtN111616
            }
        }
    }
    updateMenu2_0() {
        l_scrollSelectionForm := this.getMenuForm_0()
        l_scrollSelectionForm.deleteAll_0()
        l_gameLimitedCommandTextItemArrayFactory := GameLimitedCommandTextItemArrayFactory.getInstance_0()
        l_commandTextItemArrayFactory := l_gameLimitedCommandTextItemArrayFactory.getCommandTextItemArrayFactory_0()
        l_items := l_commandTextItemArrayFactory.getInstance_3(this.getCommandStack_0(), this.f_gameLayerManager.getBackgroundBasicColor_0(), this.f_gameLayerManager.getForegroundBasicColor_0())
        l_size := l_items.Length
        l_index := 0
        jforN112091 := true
        while ((jforN112091 ? (jforN112091 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_scrollSelectionForm.append_1(l_items[l_index + 1])
        }
        l_formType := FormTypeFactory.getInstance_0().getFormType_0()
        l_rectangle := this.f_formUtil.createFormRectangle_0()
        l_scrollSelectionForm.init_2(l_rectangle, l_formType)
    }
    pause_0() {
        this.f_gameBehavior.pause_1(this)
        this.closeMenu_0()
        super.pause_0()
        this.f_touchButtonFactory.toggle_2(this.isPaused_0(), BasicArrayListUtil.getInstance_0().getImmutableInstance_0())
        this.f_tsUtil.gc_0()
    }
    unPause_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_gameStrings.f_UNPAUSE)
        this.closeMenu_0()
        this.f_tsUtil.gc_0()
        super.unPause_0()
        this.f_touchButtonFactory.toggle_2(this.isPaused_0(), BasicArrayListUtil.getInstance_0().getImmutableInstance_0())
        this.f_gameBehavior.unPause_1(this)
    }
    isPausable_0() {
        if ((JR.eq(CurrentDisplayableFactory.getInstance_0().getUsedRunnable_0(), NullWaitGameRunnable.getInstance_0()))) {
            return true
        } else {
            return false
        }
    }
    popupMenu_0() {
        this.f_menuBehavior.popupMenu_1(this)
    }
    popupMenu2_0() {
        this.f_primaryPlayerQueue.add_1(SelectSound.getInstance_0())
        this.setMenuPaintable_1(this.getFormPaintable_0())
        this.setMenuInputProcessor_1(this.f_mainMenuInputProcessor)
        this.f_basicMotionGesturesHandler.addListenerInterface_1(this.f_mainMenuInputProcessor)
        this.f_gameKeyEventHandler.addListener_1(this.f_mainMenuInputProcessor)
    }
    toggleMenu_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_gameStrings.f_TOGGLE_MENU)
        if ((JR.eq(this.getMenuPaintable_0(), this.getOpenMenuPaintable_0()))) {
            this.pause_0()
            this.updateMenu_0()
            this.popupMenu_0()
        } else if ((JR.eq(this.getMenuPaintable_0(), this.getFormPaintable_0()))) {
            this.f_primaryPlayerQueue.add_1(SelectSound.getInstance_0())
            this.unPause_0()
        }
    }
    closeMenu_0() {
        this.f_menuBehavior.closeMenu_1(this)
    }
    closeMenu2_0() {
        this.setMenuPaintable_1(this.getOpenMenuPaintable_0())
        this.f_basicMotionGesturesHandler.removeListener_1(this.f_mainMenuInputProcessor)
        this.f_gameKeyEventHandler.removeListener_1(this.f_mainMenuInputProcessor)
        this.setMenuInputProcessor_1(this.getPopupMenuInputProcessor_0())
    }
    open_0() {
        this.f_basicMotionGesturesHandler.addListenerInterface_1(this.f_menuInputProcessor)
        this.f_gameKeyEventHandler.addListener_1(this.f_menuInputProcessor)
    }
    close_0() {
        this.f_basicMotionGesturesHandler.removeListener_1(this.f_menuInputProcessor)
        this.f_gameKeyEventHandler.removeListener_1(this.f_menuInputProcessor)
        this.f_primaryPlayerQueue.clear_0()
        this.f_secondaryPlayerQueue.clear_0()
    }
    processorInit_0() {
        this.setMainStateProcessor_1(Processor.getInstance_0())
        this.setProcessGameProcessorInit_0()
    }
    setProcessGameProcessorInit_0() {
        this.setProcessGameProcessor_1(GameProcessor().jinit_GameProcessor_1(this))
    }
    initSpecialPaint_0() {
        this.f_menuBehavior.initSpecialPaint_1(this)
    }
    init_2(l_gameLayerManager, l_buffered) {
        this.f_gameStateTimeHelper.setStartTimeTNT_0()
        this.setHighScoreSubmitted_1(false)
        this.setLayerManager_1(l_gameLayerManager)
        if ((!l_buffered)) {
            l_BUFF_MESSAGE := "XXX Not Buffering Causes Concurrency Issues XXX"
            this.f_logUtil.putF_3(l_BUFF_MESSAGE, this, this.f_commonStrings.f_CONSTRUCTOR)
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Buffering is disabled"))
        }
        this.setGameInputProcessor_1(Processor.getInstance_0())
        l_features := Features.getInstance_0()
        if (l_features.isFeature_1(GameFeatureFactory.getInstance_0().f_CHEATING)) {
            this.f_isCheating := true
            this.f_cheatProcessor := CheatGameInputProcessor().jinit_CheatGameInputProcessor_1(this)
            this.f_gameKeyEventHandler.addListener_1(this.f_cheatProcessor)
        } else {
            this.f_isCheating := false
            this.f_cheatProcessor := NoPlayerGameInput.getInstance_0()
        }
        this.f_realEndGameProcessor := EndGameProcessor().jinit_EndGameProcessor_1(this)
        this.setEndGameProcessor_1(Processor.getInstance_0())
        this.f_realStartIntermissionProcessor := StartIntermissionProcessor().jinit_StartIntermissionProcessor_1(this)
        this.f_startIntermissionProcessor := Processor.getInstance_0()
        this.setEndGameStatePaintable_1(EndGamePaintable().jinit_EndGamePaintable_1(this))
        this.setEndGamePaintable_1(NullPaintable.getInstance_0())
        this.setIntermissionPaintable_1(NullPaintable.getInstance_0())
        this.getStartIntermissionInterface_0().setListener_1(this)
    }
    notifyIntermission_1(l_enable) {
        if (l_enable) {
            this.f_startIntermissionProcessor := this.f_realStartIntermissionProcessor
        } else {
            this.f_startIntermissionProcessor := Processor.getInstance_0()
        }
        if (l_enable) {
            this.setIntermissionPaintable_1(this.getStartIntermissionPaintable_0())
        } else {
            this.setIntermissionPaintable_1(NullPaintable.getInstance_0())
        }
    }
    mediaInit_0() {
        ForcedLogUtil.log_2(this.f_commonStrings.f_NOT_IMPLEMENTED, this)
    }
    initConfigurable_1(l_abeClientInformation) {
        l_progressCanvas := ProgressCanvasFactory.getInstance_0()
        l_progressCanvas.addNormalPortion_2(50, "Setting Configurables")
        GameInitializationUtil.getInstance_0().initGame_3(l_abeClientInformation, this, this.f_gameInitializationInterfaceFactoryInterface)
        l_gameFeatureFactory := GameFeatureFactory.getInstance_0()
        l_changedGameFeatureListener := ChangedGameFeatureListener.getInstance_0()
        if (l_changedGameFeatureListener.isChangedFeature_1(l_gameFeatureFactory.f_SOUND)) {
            l_features := Features.getInstance_0()
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Sound Changing To: ").appendboolean_1(l_features.isFeature_1(l_gameFeatureFactory.f_SOUND)).toString_0(), this, "initConfigurable")
            this.mediaInit_0()
            l_changedGameFeatureListener.remove_1(l_gameFeatureFactory.f_SOUND)
        }
        l_sensorFeatureFactory := SensorFeatureFactory.getInstance_0()
        if (((l_changedGameFeatureListener.isChangedFeature_1(l_sensorFeatureFactory.f_ORIENTATION_SENSORS) || l_changedGameFeatureListener.isChangedFeature_1(l_sensorFeatureFactory.f_NO_ORIENTATION)) || l_changedGameFeatureListener.isChangedFeature_1(l_sensorFeatureFactory.f_SIMULATED_ORIENTATION_SENSORS))) {
            l_changedGameFeatureListener.remove_1(l_sensorFeatureFactory.f_NO_ORIENTATION)
            l_changedGameFeatureListener.remove_1(l_sensorFeatureFactory.f_ORIENTATION_SENSORS)
            l_changedGameFeatureListener.remove_1(l_sensorFeatureFactory.f_SIMULATED_ORIENTATION_SENSORS)
        }
        l_resourceLoadingLevelFactory := ResourceLoadingLevelFactory.getInstance_0()
        this.loadResourceLoadingLevel_1(l_resourceLoadingLevelFactory.f_LOAD_GAME)
    }
    initApp_1(l_abeClientInformation) {
        this.initConfigurable_1(l_abeClientInformation)
        this.processorInit_0()
        this.f_sensorGameUpdateProcessor.process_1(this.f_gameLayerManager)
        this.f_sensorGameUpdateProcessor.sendNotifications_1(this.f_gameLayerManager)
        this.initTouch_0()
    }
    initTouch_0() {
        l_gameInitializedEvent := GameInitializationUtil.getInstance_0().f_EVENT
        l_resourceLoadingLevelFactory := ResourceLoadingLevelFactory.getInstance_0()
        l_gameInitializedEvent.setResourceLoadingLevel_1(l_resourceLoadingLevelFactory.f_LOAD_TOUCH)
        GameInitializedEventHandler.getInstance_0().fireEvent_1(l_gameInitializedEvent)
        this.f_touchButtonFactory.defaultList_0()
        this.updateTouch_0()
        this.postInitTouch_0()
    }
    updateCurrentTouchInputFactory_1(l_nextTouchInput) {
        if ((!JR.eq(l_nextTouchInput, this.f_currentTouchInputFactory))) {
            this.f_currentTouchInputFactory := l_nextTouchInput
            PreLogUtil.put_3(this.f_currentTouchInputFactory.toString_0(), this, this.f_gameInputStrings.f_UDPATE_CURRENT_TOUCH_INPUT_FACTORY)
            this.f_touchButtonFactory.toggle_2(this.isPaused_0(), this.f_currentTouchInputFactory.getList_0())
        }
    }
    updateTouch_0() {
        this.f_gameBehavior.updateTouch_1(this)
    }
    updateTouch2_0() {
        l_features := Features.getInstance_0()
        if (l_features.isFeature_1(this.f_touchFeatureFactory.f_AUTO_HIDE_SHOW_SCREEN_BUTTONS)) {
            if ((JR.i32(this.f_gameLayerManager.getGameInfo_0().getCurrentLevel_0() - this.getStartLevel_0()) == 1)) {
                this.setTouchPaintableP_1(NullPaintable.getInstance_0())
            }
        }
    }
    postInitTouch_0() {
        this.setTouchButtonsPaintable_1(TouchButtonsPaintableFactory.getInstance_1(this.f_gameLayerManager.getForegroundBasicColor_0()))
        this.updateScreenButtonPaintable_0()
    }
    initCommands_1(l_cmdListener) {
        this.removeAllCommands_0()
        this.addCommands_0()
        this.setCommandListener_1(l_cmdListener)
    }
    addCommands_0() {
        l_gameCommandsFactory := GameCommandsFactory.getInstance_0()
        l_myCommandsFactory := MyCommandsFactory.getInstance_0()
        if ((!JR.eq(DebugFactory.getInstance_0(), NoDebug.getInstance_0()))) {
            this.addCommand_1(l_gameCommandsFactory.f_START_TRACE)
        }
        this.addCommand_1(l_gameCommandsFactory.f_RESTART_COMMAND)
        this.addCommand_1(l_myCommandsFactory.f_PAUSE_COMMAND)
        this.addCommand_1(l_gameCommandsFactory.f_QUIT_COMMAND)
        l_isOverScan := OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0().isOverScan_0()
        if (J2MEUtil.isHTML_0()) {
        } else if (SWTUtil.f_isSWT) {
        } else if ((!l_isOverScan)) {
            if ((TouchScreenFactory.getInstance_0().isTouch_0() && InGameFeatures().jinit_InGameFeatures_0().isAny_0())) {
                this.addCommand_1(InGameOptionsForm.f_DISPLAY)
            }
            this.addCommand_1(l_gameCommandsFactory.f_SAVE)
            this.addCommand_1(l_gameCommandsFactory.f_DISPLAY_LOAD_FORM)
        }
    }
    itemStateChanged_1(l_item) {
        try {
            l_itemLabel := l_item.getLabel_0()
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_commonLabels.f_ITEM_LABEL).append_1(l_itemLabel).toString_0(), this, "itemStateChanged")
            if (JR.instanceOf(l_item, "ChoiceGroup")) {
                l_gameFeatureUtil := GameFeatureUtil.getInstance_0()
                if (l_gameFeatureUtil.isExclusive_1(l_itemLabel)) {
                    l_gameFeatureUtil.updateExclusiveForChoiceGroup_1(l_item)
                } else {
                    l_gameFeatureUtil.updateMultiple_1(l_item)
                }
            }
            this.f_sensorGameUpdateProcessor.process_1(this.f_gameLayerManager)
            this.updateTouch_0()
            this.updateScreenButtonPaintable_0()
            this.f_sensorGameUpdateProcessor.sendNotifications_1(this.f_gameLayerManager)
        } catch Any as jcaughtN118256e {
            jcaughtN118256 := JR.caught(jcaughtN118256e)
            if (JR.instanceOf(jcaughtN118256, "Exception")) {
                l_e := jcaughtN118256
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "itemStateChanged", l_e)
            } else {
                throw jcaughtN118256
            }
        }
    }
    updateScreenButtonPaintable_0() {
        this.f_gameBehavior.updateScreenButtonPaintable_1(this)
    }
    updateScreenButtonPaintable2_0() {
        l_features := Features.getInstance_0()
        if (l_features.isFeature_1(this.f_touchFeatureFactory.f_AUTO_HIDE_SHOW_SCREEN_BUTTONS)) {
            this.setTouchPaintableP_1(this.getTouchButtonsPaintable_0())
            this.setStartLevel_1(this.f_gameLayerManager.getGameInfo_0().getCurrentLevel_0())
        } else if (l_features.isFeature_1(this.f_touchFeatureFactory.f_SHOW_SCREEN_BUTTONS)) {
            this.setTouchPaintableP_1(this.getTouchButtonsPaintable_0())
        } else if (l_features.isFeature_1(this.f_touchFeatureFactory.f_HIDE_SCREEN_BUTTONS)) {
            this.setTouchPaintableP_1(NullPaintable.getInstance_0())
        } else {
            this.setTouchPaintableP_1(NullPaintable.getInstance_0())
        }
    }
    getLayerManager_0() {
        return this.f_gameLayerManager
    }
    setLayerManager_1(l_layerManager) {
        this.f_gameLayerManager := l_layerManager
    }
    isGameOver_0() {
        return this.f_gameOver
    }
    setGameOver_1(l_gameOver) {
        this.f_gameOver := l_gameOver
    }
    processGameOver_0() {
        PreLogUtil.put_3(this.f_commonStrings.f_START, this, this.f_gameStrings.f_SET_GAME_OVER)
        this.setGameOver_1(true)
        this.removePauseCommand_0()
        this.setGameState_1(this.f_gameStateFactory.f_SHOW_END_RESULT_GAME_STATE)
        this.setEndGamePaintable_1(this.getEndGameStatePaintable_0())
    }
    isHighScoreSubmitted_0() {
        return this.f_highScoreSubmitted
    }
    setHighScoreSubmitted_1(l_highScoreSubmitted) {
        this.f_highScoreSubmitted := l_highScoreSubmitted
        if (l_highScoreSubmitted) {
            this.f_highScoresHelper.setSelectedHighScores_1(NullHighScoresSingletonFactory.getInstance_0())
        }
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("isHighScoreSubmitted: ").appendboolean_1(l_highScoreSubmitted).toString_0(), this, "setHighScoreSubmitted")
    }
    getGameState_0() {
        return this.f_gameState
    }
    setGameState_1(l_gameState) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_gameStrings.f_GAME_STATE).append_1(this.f_stringUtil.toString_1(l_gameState)).toString_0(), this, this.f_gameStrings.f_SET_GAME_STATE)
        this.f_gameState := l_gameState
        this.f_gameStateTimeHelper.setStartTimeTNT_0()
        this.updateEndGameProcessor_0()
        this.updateGameKeyEventProcessor_0()
        this.f_gameBehavior.setGameState_1(this)
    }
    updateGameState_0() {
        l_gameAdState := this.f_gameAdStateFactory.getCurrentInstance_0()
        l_gameAdState.processAdState_2(this.f_gameState, this.f_gameLayerManager.getGameInfo_0().getGameType_0())
        if ((!JR.eq(this.f_gameState, this.f_gameStateFactory.f_PLAYING_GAME_STATE))) {
            l_gameAdState.processPageAdState_0()
        }
    }
    updateGameKeyEventProcessor_0() {
        if (((!JR.eq(this.getGameState_0(), this.f_gameStateFactory.f_PLAYING_GAME_STATE)) || this.f_isCheating)) {
        } else {
        }
    }
    removeAllGameKeyInputListenersOnBuild_0() {
        this.removeAllGameKeyInputListeners_0()
    }
    removeAllGameKeyInputListeners_0() {
        this.f_gameBehavior.removeAllGameKeyInputListeners_1(this)
    }
    removeAllGameKeyInputListeners2_0() {
        this.f_logUtil.putF_3("Remove PlayerInput Listeners", this, "removeAllGameKeyInputListeners")
        l_index := JR.i32(this.f_localPlayerGameInputList.size_0() - 1)
        jforN120974 := true
        while ((jforN120974 ? (jforN120974 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_playerGameInput := this.f_localPlayerGameInputList.get_1(l_index)
            this.removeKeyInputListener_1(l_playerGameInput)
            l_playerGameInput.removeNonAIInputGameKeyEvents_0()
        }
    }
    removeKeyInputListener_1(l_playerGameInput) {
        this.f_gameKeyEventHandler.removeListener_1(l_playerGameInput)
    }
    updateEndGameProcessor_0() {
        this.f_gameBehavior.updateEndGameProcessor_1(this)
    }
    updateEndGameProcessor2_0() {
        if (((JR.eq(this.getGameState_0(), this.f_gameStateFactory.f_SHOW_END_RESULT_GAME_STATE)) || (JR.eq(this.getGameState_0(), this.f_gameStateFactory.f_SHOW_HIGH_SCORE_GAME_STATE)))) {
            this.setEndGameProcessor_1(this.f_realEndGameProcessor)
        } else {
            this.setEndGameProcessor_1(Processor.getInstance_0())
        }
    }
    buildGameInit_1(l_isPortion) {
    }
    cleanupGame_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CLEANUP)
        l_progressCanvas := ProgressCanvasFactory.getInstance_0()
        l_progressCanvas.addNormalPortion_2(10, "Cleaning Up")
        this.f_primaryPlayerQueue.clear_0()
        this.f_secondaryPlayerQueue.clear_0()
        GameLevelDisplayChangeEventListenersFactory.getInstance_0().clear_0()
    }
    loadResourceLoadingLevel_1(l_resourceLoadingLevel) {
        l_gameInitializedEvent := GameInitializationUtil.getInstance_0().f_EVENT
        l_gameInitializedEvent.setResourceLoadingLevel_1(l_resourceLoadingLevel)
        GameInitializedEventHandler.getInstance_0().fireEvent_1(l_gameInitializedEvent)
    }
    loadResources_1(l_level) {
        l_gameInitializedEvent := GameInitializationUtil.getInstance_0().f_EVENT
        l_gameInitializedEvent.setLevel_1(l_level)
        GameInitializedEventHandler.getInstance_0().fireEvent_1(l_gameInitializedEvent)
    }
    updateColor_0() {
    }
    buildGame_1(l_portion) {
        this.f_screenCapture.endRecording_0()
        this.f_screenCapture.startRecording_0()
        l_progressCanvas := ProgressCanvasFactory.getInstance_0()
        l_features := Features.getInstance_0()
        l_progressCanvas.addNormalPortion_2(l_portion, "Generic Build")
        this.removeAllGameKeyInputListenersOnBuild_0()
        this.updateTouch_0()
        l_progressCanvas.addNormalPortion_2(l_portion, "High Scores")
        this.f_highScoresFactoryInterface.fetchHighScores_2(this.f_gameLayerManager.getGameInfo_0(), this.f_highScoresHelper)
        this.setHighScoresPaintable_1(NullPaintable.getInstance_0())
        l_progressCanvas.addNormalPortion_2(l_portion, "Finishing.")
        this.getEndGameInfoP_0().update_2(this.getLayerManager_0().getGameInfo_0(), this)
        this.f_isSingleKeyRepeatableProcessing := l_features.isFeature_1(InputFeatureFactory.getInstance_0().f_SINGLE_KEY_REPEAT_PRESS)
        this.setGameOver_1(false)
        l_progressCanvas.addNormalPortion_2(l_portion, "Finishing..")
        this.updateColor_0()
        this.getStartIntermissionPaintable_0().update_0()
        if ((!this.isRunningInAnotherThread_0())) {
            return
        }
        l_progressCanvas.addNormalPortion_2(l_portion, "Finishing...")
        if ((this.isMainCanvas_0() || (!this.isInitialized_0()))) {
            if (l_features.isFeature_1(MainFeatureFactory.getInstance_0().f_LOAD_ONDEMAND)) {
                if ((this.getCustomCommandListener_0() != JNull)) {
                    l_progressCanvas.end_0()
                }
            } else {
                l_progressCanvas.end_0()
            }
            this.setInitialized_1(true)
        }
        if ((JR.eq(this.getCustomCommandListener_0(), NullCommandListener.f_NULL_COMMAND_LISTENER))) {
            this.f_logUtil.putF_3("Show Game Paintable in DemoCanvas Thread", this, this.f_BUILD_GAME)
            this.f_gameCanvasStartListener.showGamePaintable_0()
        } else {
            this.f_logUtil.putF_3("No GameCanvasStartListener", this, this.f_BUILD_GAME)
        }
        this.f_colorFillPaintable.setBasicColorP_1(this.f_gameLayerManager.getBackgroundBasicColor_0())
        this.f_gameBehavior.buildGame_1(this)
    }
    buildGame2_0() {
        PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(this.f_gameInputStrings.f_ENABLE_PLAYER_GAME_INPUTS).appendint_1(this.f_localPlayerGameInputList.size_0()).toString_0(), this, this.f_BUILD_GAME)
        l_playerGameInput := JNull
        l_index := JR.i32(this.f_localPlayerGameInputList.size_0() - 1)
        jforN123580 := true
        while ((jforN123580 ? (jforN123580 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_playerGameInput := this.f_localPlayerGameInputList.get_1(l_index)
            PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(this.f_gameInputStrings.f_ENABLE_PLAYER_GAME_INPUT).append_1(l_playerGameInput.toString_0()).toString_0(), this, this.f_BUILD_GAME)
            l_playerGameInput.removeNonAIInputGameKeyEvents_0()
            this.addKeyInputListener_1(l_playerGameInput)
        }
    }
    addKeyInputListener_1(l_playerGameInput) {
        GameKeyEventHandler.getInstance_0().addListenerForPlayer_2(l_playerGameInput, l_playerGameInput.getPlayerInputId_0())
    }
    setGameCanvasStartListener_1(l_gameCanvasStartListener) {
        this.f_gameCanvasStartListener := l_gameCanvasStartListener
    }
    loadState_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_LOAD)
        l_hashtable := this.getLoadStateHashtable_0()
        if (((l_hashtable != JNull) && (l_hashtable.size_0() > 0))) {
            l_levelAsString := l_hashtable.get_1(GameInfo.f_LEVEL_NAME)
            l_level := JInteger.valueOf_1(l_levelAsString).intValue_0()
            l_gameInfo := this.f_gameLayerManager.getGameInfo_0()
            l_gameInfo.setCurrentLevel_1(l_level)
        }
    }
    getLoadStateHashtable_0() {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_commonLabels.f_START_LABEL).append_1(this.f_stringUtil.toString_1(this.f_hashtable)).toString_0(), this, "getLoadStateHashtable")
        return this.f_hashtable
    }
    setLoadStateHashtable_1(l_hashtable) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_commonLabels.f_START_LABEL).append_1(this.f_stringUtil.toString_1(l_hashtable)).toString_0(), this, "setLoadStateHashtable")
        this.f_hashtable := l_hashtable
    }
    getCurrentStateHashtable_0() {
        l_hashtable := this.f_stdUtil.createHashtable_0()
        l_level := this.f_gameLayerManager.getGameInfo_0().getCurrentLevel_0()
        l_hashtable.put_2(GameInfo.f_LEVEL_NAME.toString_0(), JInteger.toString_1(l_level))
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("End: ").append_1(this.f_stringUtil.toString_1(l_hashtable)).toString_0(), this, "getCurrentStateHashtable")
        return l_hashtable
    }
    paintGameOver_1(l_graphics) {
        ForcedLogUtil.log_2(this.f_commonStrings.f_NOT_IMPLEMENTED, this)
    }
    draw_1_Graphics(l_graphics) {
        this.f_colorFillPaintable.paint_1(l_graphics)
        this.f_basicSetColorUtil.setBasicColorP_2(l_graphics, this.f_gameLayerManager.getForegroundBasicColor_0())
        this.f_gameSpecificPaintable.paint_1(l_graphics)
    }
    clear_1(l_graphics) {
        this.f_colorFillPaintable.paint_1(l_graphics)
    }
    paint_1(l_graphics) {
        this.f_myFontProcessor.process_1(l_graphics)
        this.f_baseGameStatistics.nextRefresh_0()
        this.draw_1(l_graphics)
        this.f_menuPaintable.paint_1(l_graphics)
        this.f_progressPaintable.paint_1(l_graphics)
    }
    paintThreed_1(l_graphics) {
    }
    processEndLevelIntermissionGameState_0() {
    }
    nonBotPaint_1(l_graphics) {
        this.f_endGamePaintable.paint_1(l_graphics)
        this.f_intermissionPaintable.paint_1(l_graphics)
        this.paintIntermission_1(l_graphics)
        this.f_touchPaintable.paint_1(l_graphics)
    }
    paintIntermission_1(l_graphics) {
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
        this.f_inputProcessor.keyPressedByDevice_2(l_keyCode, l_deviceId)
    }
    keyRepeatedByDevice_2(l_keyCode, l_deviceId) {
        if (this.f_isSingleKeyRepeatableProcessing) {
            this.f_inputProcessor.keyPressedByDevice_2(l_keyCode, l_deviceId)
        }
    }
    keyReleasedByDevice_2(l_keyCode, l_deviceId) {
        this.f_inputProcessor.keyReleasedByDevice_3(this, l_keyCode, l_deviceId)
    }
    handleRawKey_3(l_keyCode, l_deviceId, l_repeated) {
    }
    endProgress_1(l_isProgress) {
        l_portion := 30
        if ((l_isProgress && this.isMainCanvas_0())) {
            l_myCommandsFactory := MyCommandsFactory.getInstance_0()
            l_progressCanvas := ProgressCanvasFactory.getInstance_0()
            l_progressCanvas.start_0()
            this.getCustomCommandListener_0().commandAction_2(l_myCommandsFactory.f_SET_DISPLAYABLE, l_progressCanvas)
            l_portion := 4
        }
        return l_portion
    }
    processPlayingGame_0() {
        this.f_cheatProcessor.update_0()
        this.f_sensorGameUpdateProcessor.getInputSensor_0().update_0()
        this.f_gameInputProcessor.process_0()
        this.f_gameLayerManager.process_0()
        this.f_startIntermissionProcessor.process_0()
    }
    threadInit_0() {
    }
    processGame_0() {
        super.process_0()
        if (AllBinaryMediaManager.update_0()) {
            if ((!this.f_primaryPlayerQueue.process_0())) {
                this.f_secondaryPlayerQueue.process_0()
            }
        }
        this.f_mainStateProcessor.process_0()
        this.f_menuInputProcessor.processInputList_0()
        this.f_endGameProcessor.process_0()
        this.f_baseGameStatistics.nextFrame_0()
    }
    notifyDonePainting_0() {
        if (true) {
            this.f_threadObjectUtil.notifyObject_1(this)
        }
    }
    shouldWait_0() {
        l_features := Features.getInstance_0()
        if (AndroidUtil.isAndroid_0()) {
        } else if (l_features.isFeature_1(this.f_openGLFeatureFactory.f_OPENGL_2D)) {
        } else {
            if (l_features.isDefault_1(this.f_openGLFeatureFactory.f_OPENGL)) {
                l_openGLImageSpecificFactory := OpenGLImageSpecificFactory.getInstance_0()
                while (l_openGLImageSpecificFactory.f_updating) {
                    JThread.sleep_1(this.f_YIELD_SLEEP)
                }
            }
        }
    }
    run_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START_RUNNABLE, this, this.f_commonStrings.f_RUN)
            l_progressCanvas := ProgressCanvasFactory.getInstance_0()
            l_progressCanvas.addNormalPortion_2(50, "Game Thread")
            this.setCurrentThread_0()
            this.setRunning_1(true)
            if ((JR.eq(this.getCustomCommandListener_0(), NullCommandListener.f_NULL_COMMAND_LISTENER))) {
                JThread.sleep_1(this.f_YIELD_SLEEP)
            }
            this.shouldWait_0()
            this.threadInit_0()
            if ((JR.eq(this.getCustomCommandListener_0(), NullCommandListener.f_NULL_COMMAND_LISTENER))) {
                JThread.sleep_1(this.f_YIELD_SLEEP)
            }
            this.open_0()
            l_gameAdState := this.f_gameAdStateFactory.getCurrentInstance_0()
            l_gameAdState.init_0()
            l_gameAdState.setGameIsReady_1(true)
            this.f_gameBehavior.run_1(this)
            this.f_logUtil.putF_3(this.f_commonStrings.f_END_RUNNABLE, this, this.f_commonStrings.f_RUN)
        } catch Any as jcaughtN128393e {
            jcaughtN128393 := JR.caught(jcaughtN128393e)
            if (JR.instanceOf(jcaughtN128393, "Exception")) {
                l_e := jcaughtN128393
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN128393
            }
        }
    }
    run2_0() {
        l_features := Features.getInstance_0()
        if ((l_features.isDefault_1(this.f_openGLFeatureFactory.f_OPENGL_AS_GAME_THREAD) || J2MEUtil.isHTML_0())) {
            if (l_features.isDefault_1(this.f_openGLFeatureFactory.f_OPENGL_AS_GAME_THREAD)) {
                this.f_logUtil.putF_3(this.f_openGLFeatureFactory.f_OPENGL_AS_GAME_THREAD.getName_0(), this, this.f_commonStrings.f_RUN)
            }
            if (J2MEUtil.isHTML_0()) {
                this.f_logUtil.putF_3(GraphicsStrings.getInstance_0().f_HTML, this, this.f_commonStrings.f_RUN)
            }
            l_currentDisplayableFactory := CurrentDisplayableFactory.getInstance_0()
            l_currentDisplayableFactory.setRunnable_1(this.f_gameRunnable)
            l_currentDisplayableFactory.setDisplayable_1(this)
            OpenGLThreadUtil.getInstance_0().onResume_0()
        } else if (l_features.isDefault_1(this.f_openGLFeatureFactory.f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)) {
            this.f_logUtil.putF_3(this.f_openGLFeatureFactory.f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS.getName_0(), this, this.f_commonStrings.f_RUN)
            OpenGLThreadUtil.getInstance_0().onResume_0()
            while (this.isRunning_0()) {
                this.run3_0()
            }
            this.end_0()
        } else {
            this.f_logUtil.putF_3("this thread", this, this.f_commonStrings.f_RUN)
            while (this.isRunning_0()) {
                this.run3_0()
            }
            this.end_0()
        }
    }
    run3_0() {
        this.f_loopTimeHelper.setStartTime_1(this.f_gameTickTimeDelayHelper.setStartTime_0())
        this.f_gameTickDisplayInfoSingleton.update_0()
        this.processGame_0()
        this.processLoopSleep_0()
    }
    setRunning_1(l_running) {
        super.setRunning_1(l_running)
        try {
            l_features := Features.getInstance_0()
            if (l_running) {
            } else {
                if ((l_features.isDefault_1(this.f_openGLFeatureFactory.f_OPENGL) || SWTUtil.f_isSWT)) {
                    if ((!JR.eq(this.f_gameLayerManager.getGameInfo_0().getGameType_0(), this.f_gameTypeFactory.f_BOT))) {
                        l_currentDisplayableFactory := CurrentDisplayableFactory.getInstance_0()
                        l_currentDisplayableFactory.clearRunnable_0()
                    }
                    this.end_0()
                }
            }
        } catch Any as jcaughtN130125e {
            jcaughtN130125 := JR.caught(jcaughtN130125e)
            if (JR.instanceOf(jcaughtN130125, "Exception")) {
                l_e := jcaughtN130125
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_SET_RUNNING, l_e)
            } else {
                throw jcaughtN130125
            }
        }
    }
    end_0() {
        this.f_screenCapture.endRecording_0()
        this.f_baseGameStatistics.add_1(StringMaker().jinit_StringMaker_0().append_1(this.f_baseGameStatistics.toString_0()).append_1(CommonSeps.getInstance_0().f_NEW_LINE).toString_0())
        this.f_baseGameStatistics.init_0()
        this.f_gameKeyEventHandler.removeListener_1(this.f_cheatProcessor)
        this.close_0()
        this.removeAllGameKeyInputListeners_0()
        this.endGameThread_0()
    }
    endGameThread_0() {
        DisplayChangeEventHandler.getInstance_0().removeListener_1(this)
        GameLevelDisplayChangeEventListenersFactory.getInstance_0().clear_0()
        l_gameAdState := this.f_gameAdStateFactory.getCurrentInstance_0()
        l_gameAdState.notPlayingAdState_0()
    }
    createHighScore_1(l_score) {
        l_gameInfo := this.f_gameLayerManager.getGameInfo_0()
        return HighScore().jinit_HighScore_4(0, "NONE", GameInfo().jinit_GameInfo_5(l_gameInfo.getGameType_0(), l_gameInfo.getGameMode_0(), PlayerTypesFactory.getInstance_0().f_PLAYER_TYPE_ONE, 0, 0), l_score)
    }
    setHighScore_5(l_abeClientInformation, l_name, l_score, l_autoSubmit, l_isLast) {
        this.f_gameBehavior.setHighScore_6(l_abeClientInformation, this, l_name, l_score, l_autoSubmit, l_isLast)
    }
    setHighScore2_5(l_abeClientInformation, l_name, l_score, l_autoSubmit, l_isLast) {
        l_highScore := this.createHighScore_1(l_score)
        l_textBox := HighScoreTextBox().jinit_HighScoreTextBox_9(this.f_highScoresFactoryInterface, this.f_highScoresHelper, l_abeClientInformation, this.f_gameLayerManager.getGameInfo_0(), this.getCustomCommandListener_0(), l_name, l_highScore, this.f_gameLayerManager.getBackgroundBasicColor_0(), this.f_gameLayerManager.getForegroundBasicColor_0())
        if (l_isLast) {
            this.getCustomCommandListener_0().commandAction_2(GameCommandsFactory.getInstance_0().f_SET_MENU_DISPLAYABLE, l_textBox)
        }
        if (l_autoSubmit) {
            SecondaryThreadPool.getInstance_0().runTask_1(SaveHighScoreRunnable().jinit_SaveHighScoreRunnable_2(l_isLast, l_textBox))
        }
    }
    getGameStateTimeHelper_0() {
        return this.f_gameStateTimeHelper
    }
    setInitialized_1(l_initialized) {
        this.f_initialized := l_initialized
    }
    isInitialized_0() {
        return this.f_initialized
    }
    getSourceId_0() {
        return AllBinaryGameCanvas.f_id
    }
    setProgressPaintable_1(l_paintable) {
        this.f_progressPaintable := l_paintable
    }
    getStartIntermissionInterface_0() {
        return this.f_startIntermissionInterface
    }
    getEndLevelIntermissionInterface_0() {
        return this.f_endLevelIntermissionInterface
    }
    setTouchPaintableP_1(l_paintable) {
        this.f_touchPaintable := l_paintable
    }
    getTouchPaintableP_0() {
        return this.f_touchPaintable
    }
    setEndGamePaintable_1(l_endGamePaintable) {
        this.f_endGamePaintable := l_endGamePaintable
    }
    getEndGamePaintable_0() {
        return this.f_endGamePaintable
    }
    setIntermissionPaintable_1(l_intermissionPaintable) {
        this.f_intermissionPaintable := l_intermissionPaintable
    }
    getIntermissionPaintable_0() {
        return this.f_intermissionPaintable
    }
    getEndGameInfoP_0() {
        return this.f_endGameInfo
    }
    setHighScoresPaintable_1(l_highScoresPaintable) {
        this.f_highScoresPaintable := l_highScoresPaintable
    }
    getHighScoresPaintable_0() {
        return this.f_highScoresPaintable
    }
    getRealHighScoresPaintable_0() {
        return this.f_realHighScoresPaintable
    }
    clearPlayerGameInputList_0() {
        l_playerGameInput := JNull
        l_index := JR.i32(this.f_localPlayerGameInputList.size_0() - 1)
        jforN133033 := true
        while ((jforN133033 ? (jforN133033 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_playerGameInput := this.f_localPlayerGameInputList.get_1(l_index)
            this.f_gameKeyEventHandler.removeListener_1(l_playerGameInput)
        }
        this.f_localPlayerGameInputList.clear_0()
    }
    addPlayerGameInput_1(l_playerGameInput) {
        this.f_localPlayerGameInputList.add_1(l_playerGameInput)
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
    getStartLevel_0() {
        return this.f_startLevel
    }
    setStartLevel_1(l_startLevel) {
        this.f_startLevel := l_startLevel
    }
    setTouchButtonsPaintable_1(l_touchButtonsPaintable) {
        this.f_touchButtonsPaintable := l_touchButtonsPaintable
    }
    getTouchButtonsPaintable_0() {
        return this.f_touchButtonsPaintable
    }
    setGameInputProcessor_1(l_gameInputProcessor) {
        this.f_gameInputProcessor := l_gameInputProcessor
    }
    getGameInputProcessor_0() {
        return this.f_gameInputProcessor
    }
    setEndGameProcessor_1(l_endGameProcessor) {
        this.f_endGameProcessor := l_endGameProcessor
    }
    getEndGameProcessor_0() {
        return this.f_endGameProcessor
    }
    setEndGameStatePaintable_1(l_endGameStatePaintable) {
        this.f_endGameStatePaintable := l_endGameStatePaintable
    }
    getEndGameStatePaintable_0() {
        return this.f_endGameStatePaintable
    }
    setNonBotPaintableP_1(l_nonBotPaintable) {
        this.f_nonBotPaintable := l_nonBotPaintable
    }
    getNonBotPaintableP_0() {
        return this.f_nonBotPaintable
    }
    setStartIntermissionPaintable_1(l_startIntermissionPaintable) {
        this.f_startIntermissionPaintable := l_startIntermissionPaintable
    }
    getStartIntermissionPaintable_0() {
        return this.f_startIntermissionPaintable
    }
    setMainStateProcessor_1(l_mainStateProcessor) {
        this.f_mainStateProcessor := l_mainStateProcessor
    }
    getMainStateProcessor_0() {
        return this.f_mainStateProcessor
    }
    setProcessGameProcessor_1(l_processGameProcessor) {
        this.f_processGameProcessor := l_processGameProcessor
    }
    getProcessGameProcessor_0() {
        return this.f_processGameProcessor
    }
    setOpenMenuPaintable_1(l_openMenuPaintable) {
        this.f_openMenuPaintable := l_openMenuPaintable
    }
    getOpenMenuPaintable_0() {
        return this.f_openMenuPaintable
    }
    setPopupMenuInputProcessor_1(l_popupMenuInputProcessor) {
        this.f_popupMenuInputProcessor := l_popupMenuInputProcessor
    }
    getPopupMenuInputProcessor_0() {
        return this.f_popupMenuInputProcessor
    }
    getSensorGameUpdateProcessor_0() {
        return this.f_sensorGameUpdateProcessor
    }
    getRawGameInputProcessor_0() {
        return this.f_rawGameInputProcessor
    }
    getRawInputProcessor_0() {
        return this.f_rawInputProcessor
    }
    setInputProcessor_1(l_inputProcessor) {
        this.f_inputProcessor := l_inputProcessor
    }
    getInputProcessor_0() {
        return this.f_inputProcessor
    }
    setMenuPaintable_1(l_menuPaintable) {
        this.f_menuPaintable := l_menuPaintable
    }
    getMenuPaintable_0() {
        return this.f_menuPaintable
    }
    setFormPaintable_1(l_formPaintable) {
        this.f_formPaintable := l_formPaintable
    }
    getFormPaintable_0() {
        return this.f_formPaintable
    }
    setGameSpecificPaintableP_1(l_gameSpecificPaintable) {
        this.f_gameSpecificPaintable := l_gameSpecificPaintable
    }
    getGameSpecificPaintableP_0() {
        return this.f_gameSpecificPaintable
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
    getType_0() {
        return AllBinaryGameCanvas.f_TYPE
    }
    getTitle_0() {
        return super.getTitle_0()
    }
    isPaused_0() {
        return super.isPaused_0()
    }
    draw_1_GL(a1) {
        return JR.superCall(RunnableCanvas, this, "draw_1_GL", "draw_1", a1)
    }
    draw_1(a1) {
        if (JR.isA(a1, "Graphics"))
            return this.draw_1_Graphics(a1)
        return this.draw_1_GL(a1)
    }
}


