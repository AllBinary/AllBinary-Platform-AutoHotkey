; Generated Code Do Not Modify
; package org.allbinary.game.midlet

class GameMidlet extends ProgressMidlet {
    static jinterfaces := " CommandListener "
    f_enumerationUtil := JNull
    f_basicColorFactory := JNull
    f_features := JNull
    f_midletStrings := JNull
    f_myCommandsFactory := JNull
    f_gameStrings := JNull
    f_gameAdStateFactory := JNull
    f_gameStateFactory := JNull
    f_tsUtil := JNull
    f_DISPLAYABLE := JNull
    f_COMMAND_NAME := JNull
    f_NO_COMMAND := JNull
    f_NO_DISPLAYABLE := JNull
    f_COMMAND_ACTION := JNull
    f_PAUSE_APP_BACKGROUND := JNull
    f_UN_PAUSE_APP_BACKGROUND := JNull
    f_aboutCommandProcessor := JNull
    f_webCommandProcessor := JNull
    f_gameMidletStateFactory := JNull
    f_gameStartTimeHelper := JNull
    f_fullScreenUtil := JNull
    f_debugInterface := JNull
    f_allbinaryGameCanvasRunnableInterface := JNull
    f_thread := JNull
    f_loadGameForm := JNull
    f_isFullScreen := false
    f_resized := false
    f_startedBefore := false

    initFields_GameMidlet() {
        this.f_enumerationUtil := EnumerationUtil.getInstance_0()
        this.f_basicColorFactory := BasicColorFactory.getInstance_0()
        this.f_features := Features.getInstance_0()
        this.f_midletStrings := MidletStrings.getInstance_0()
        this.f_myCommandsFactory := MyCommandsFactory.getInstance_0()
        this.f_gameStrings := GameStrings.getInstance_0()
        this.f_gameAdStateFactory := GameAdStateFactory.getInstance_0()
        this.f_gameStateFactory := GameStateFactory.getInstance_0()
        this.f_tsUtil := TsUtil.getInstance_0()
        this.f_DISPLAYABLE := " Displayable: "
        this.f_COMMAND_NAME := "command Name/Label: "
        this.f_NO_COMMAND := "No Command"
        this.f_NO_DISPLAYABLE := "No Displayable"
        this.f_COMMAND_ACTION := StringMaker().jinit_StringMaker_0().append_1("GameMidlet::").append_1(this.f_midletStrings.f_COMMAND_ACTION).toString_0()
        this.f_PAUSE_APP_BACKGROUND := "pauseAppBackground"
        this.f_UN_PAUSE_APP_BACKGROUND := "unPauseAppBackground"
        this.f_aboutCommandProcessor := AboutCommandProcessor.getInstance_0()
        this.f_webCommandProcessor := WebCommandProcessor.getInstance_0()
        this.f_gameMidletStateFactory := GameMidletStateFactory.getInstance_0()
        this.f_gameStartTimeHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(240)
        this.f_fullScreenUtil := FullScreenUtil.getInstance_0()
        this.f_allbinaryGameCanvasRunnableInterface := NullGameCanvasRunnable.f_NULL_GAME_CANVAS_RUNNABLE
        this.f_thread := NullThread.f_NULL_THREAD
        this.f_startedBefore := false
    }
    jinit_GameMidlet_1(l_clientInformationFactory) {
        this.jinit_ProgressMidlet_1(l_clientInformationFactory)
        this.initFields_GameMidlet()
        SmallIntegerSingletonFactory.getInstance_0().initWithRange_2(0x291, 6)
        this.f_loadGameForm := CommandForm.getNullCommandForm_0()
        l_progressCanvas := ProgressCanvasFactory.getInstance_0()
        l_progressCanvas.init_1(this)
        GameFeatureEventHandler.getInstance_0().addListenerInterface_1(ChangedGameFeatureListener.getInstance_0())
        GamePersistanceSingleton.getInstance_0().clear_0()
        this.f_debugInterface := DebugFactory.getInstance_0()
        this.init_0()
        return this
    }
    init_0() {
    }
    setDemo_0() {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    createGame_0() {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    mediaShutdown_0() {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    stopAll_0() {
    }
    pauseApp_0() {
        this.pauseAppBackground_1(true)
        l_gameAdState := this.f_gameAdStateFactory.getCurrentInstance_0()
        l_gameAdState.getAdvertisements_0().stopAll_0()
    }
    pauseAppBackground_1(l_background) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_PAUSE_APP_BACKGROUND)
        if ((!JR.eq(this.f_allbinaryGameCanvasRunnableInterface, NullGameCanvasRunnable.f_NULL_GAME_CANVAS_RUNNABLE))) {
            this.f_allbinaryGameCanvasRunnableInterface.pause_0()
        } else {
            this.f_logUtil.putF_3("<<<<<< Null", this, this.f_PAUSE_APP_BACKGROUND)
        }
        AllBinarySensorManager.getInstance_0().shutdown_0()
    }
    unPauseApp_0() {
        this.unPauseAppBackground_1(true)
        l_gameAdState := this.f_gameAdStateFactory.getCurrentInstance_0()
        l_gameAdState.getAdvertisements_0().startAll_0()
    }
    unPauseAppBackground_1(l_background) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_UN_PAUSE_APP_BACKGROUND)
        AllBinarySensorManager.getInstance_0().init_0()
        l_gameCanvasRunnableInterface := this.f_allbinaryGameCanvasRunnableInterface
        if ((!JR.eq(l_gameCanvasRunnableInterface, NullGameCanvasRunnable.f_NULL_GAME_CANVAS_RUNNABLE))) {
            l_gameCanvasRunnableInterface.unPause_0()
        } else {
            this.f_logUtil.putF_3("<<<<<< Null", this, this.f_UN_PAUSE_APP_BACKGROUND)
        }
    }
    destroyAppInRunnable_2(l_unconditional, l_isProgress) {
        l_progressCanvas := ProgressCanvasFactory.getInstance_0()
        if (l_isProgress) {
            l_progressCanvas.start_0()
            this.commandAction_2(this.f_myCommandsFactory.f_SET_DISPLAYABLE, l_progressCanvas)
        }
        this.destroyApp_1(l_unconditional)
        if (l_isProgress) {
            l_progressCanvas.end_0()
        }
    }
    destroyApp_1(l_unconditional) {
        l_METHOD_NAME := "GameMidlet::destroyApp"
        try {
            PreLogUtil.put_3(GameStatisticsFactory.getInstance_0().toString_0(), this, l_METHOD_NAME)
            l_gameAdState := this.f_gameAdStateFactory.getCurrentInstance_0()
            l_gameAdState.getAdvertisements_0().stopAll_0()
            if ((!this.isDestroyed_0())) {
                this.stopGameCanvasRunnableInterface_0()
                this.setGameCanvasRunnableInterface_1(NullGameCanvasRunnable.f_NULL_GAME_CANVAS_RUNNABLE)
                this.mediaShutdown_0()
            } else {
                this.f_logUtil.putF_3("Midlet Managment Error: Midlet Should Only Be Destroyed Once", this, l_METHOD_NAME)
            }
            super.destroyApp_1(true)
            PreLogUtil.put_3(this.f_commonStrings.f_END, this, l_METHOD_NAME)
        } catch Any as jcaughtN103448e {
            jcaughtN103448 := JR.caught(jcaughtN103448e)
            if (JR.instanceOf(jcaughtN103448, "Exception")) {
                l_e := jcaughtN103448
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, l_METHOD_NAME, l_e)
            } else {
                throw jcaughtN103448
            }
        }
        this.f_logUtil.putF_3(this.f_commonStrings.f_END, this, l_METHOD_NAME)
    }
    startApp_0() {
        try {
            l_gameAdState := this.f_gameAdStateFactory.getCurrentInstance_0()
            l_gameAdState.getAdvertisements_0().startAll_0()
            l_START_APP := "startApp"
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, l_START_APP)
            l_gameCanvasRunnableInterface := this.f_allbinaryGameCanvasRunnableInterface
            if ((JR.eq(l_gameCanvasRunnableInterface, NullGameCanvasRunnable.f_NULL_GAME_CANVAS_RUNNABLE))) {
                this.f_gameMidletStateFactory.setCurrentGameState_1(this.f_gameStateFactory.f_NO_GAME_STATE)
                this.setDemo_0()
            } else {
                this.f_logUtil.putF_3("GameCanvasRunnableInterface is available", this, l_START_APP)
                if ((JR.eq(l_gameCanvasRunnableInterface, this.getCurrentDisplayable_0()))) {
                    this.unPauseAppBackground_1(false)
                } else {
                    this.f_logUtil.putF_3("GameCanvasRunnableInterface is not current displayable", this, l_START_APP)
                }
            }
        } catch Any as jcaughtN104028e {
            jcaughtN104028 := JR.caught(jcaughtN104028e)
            if (JR.instanceOf(jcaughtN104028, "Exception")) {
                l_e := jcaughtN104028
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "startApp", l_e)
            this.destroyApp_1(false)
            this.notifyDestroyed_0()
            } else {
                throw jcaughtN104028
            }
        }
    }
    commandAction_2(l_command, l_displayable) {
        try {
            l_displayableAsString := this.f_NO_DISPLAYABLE
            if ((l_displayable != JNull)) {
                l_displayableAsString := l_displayable.toString_0()
            }
            l_label := this.f_NO_COMMAND
            if ((l_command != JNull)) {
                l_label := l_command.getLabel_0()
            }
            PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(this.f_COMMAND_NAME).append_1(l_label).append_1(this.f_DISPLAYABLE).append_1(l_displayableAsString).toString_0(), this, this.f_COMMAND_ACTION)
            l_gameCommandsFactory := GameCommandsFactory.getInstance_0()
            l_allbinaryGameCanvasRunnableInterface := this.f_allbinaryGameCanvasRunnableInterface
            l_gameCanvasRunnableInterface := l_allbinaryGameCanvasRunnableInterface
            if ((JR.eq(l_command, l_gameCommandsFactory.f_SHOW_GAME_CANVAS))) {
                if (((!JR.eq(this.getDisplay_0().getCurrent_0(), l_gameCanvasRunnableInterface)) && (!JR.eq(l_allbinaryGameCanvasRunnableInterface.getType_0(), NullGameCanvasRunnable.f_NULL_GAME_CANVAS_RUNNABLE.getType_0())))) {
                    this.setDisplay_1(l_gameCanvasRunnableInterface)
                }
                this.unPauseAppBackground_1(false)
            } else if ((JR.eq(l_command, l_gameCommandsFactory.f_CLOSE_AND_SHOW_GAME_CANVAS))) {
                l_menuListener := l_displayable
                l_menuListener.close_0()
                this.setDisplay_1(l_gameCanvasRunnableInterface)
                this.unPauseAppBackground_1(false)
            } else if ((JR.eq(l_command, l_gameCommandsFactory.f_EXIT_COMMAND))) {
                if ((GameMidletEventHandler.getInstance_0().getEventListenerInterfaceListP_0().size_0() == 0)) {
                    this.exitProgress_1(true)
                }
                GameMidletEventHandler.getInstance_0().fireEvent_1(DemoGameMidletEvent().jinit_DemoGameMidletEvent_2(this, DemoGameMidletStateFactory.getInstance_0().f_NONE))
            } else if ((JR.eq(l_command, l_gameCommandsFactory.f_EXIT_WITHOUT_PROGRESS_COMMAND))) {
                this.exitProgress_1(false)
            } else if ((((JR.eq(l_command, l_gameCommandsFactory.f_START_COMMAND)) || (JR.eq(l_command, l_gameCommandsFactory.f_RESTART_COMMAND))) || (JR.eq(l_command, l_gameCommandsFactory.f_CONTINUE_COMMAND)))) {
                if (((!JR.eq(this.f_gameMidletStateFactory.getCurrentGameState_0(), this.f_gameStateFactory.f_PLAYING_GAME_STATE)) || (JR.eq(l_command, l_gameCommandsFactory.f_RESTART_COMMAND)))) {
                    if (this.f_gameStartTimeHelper.isTimeTNT_0()) {
                        if (((JR.eq(l_command, l_gameCommandsFactory.f_START_COMMAND)) && this.isDemoLoading_0())) {
                            this.f_logUtil.putF_3("Trying to Start Game Before Loading Complete", this, this.f_midletStrings.f_COMMAND_ACTION)
                        } else {
                            this.f_startedBefore := true
                            this.createGame_0()
                            this.f_gameMidletStateFactory.setCurrentGameState_1(this.f_gameStateFactory.f_PLAYING_GAME_STATE)
                        }
                    } else {
                        this.f_logUtil.putF_3("Starting Game Too Often", this, this.f_midletStrings.f_COMMAND_ACTION)
                    }
                } else {
                    this.f_logUtil.putF_3("Already in playing state", this, this.f_COMMAND_ACTION)
                }
            } else if ((JR.eq(l_command, l_gameCommandsFactory.f_BUY_COMMAND))) {
                l_inApplicationPurchaseFactory := InApplicationPurchaseFactory.getInstance_0()
                l_list := LockableFeatureFactory.getInstance_0().getList_0()
                l_lockableFeature := l_list.get_1(0)
                if (((l_list.size_0() > 0) && (!l_inApplicationPurchaseFactory.isPurchased_1(l_lockableFeature)))) {
                    l_inApplicationPurchaseFactory.purchase_1(l_lockableFeature)
                } else {
                    TextNotificationUtil.getInstance_0().fireSuccess_1("Already Purchased")
                }
            } else if ((JR.eq(l_command, l_gameCommandsFactory.f_QUIT_COMMAND))) {
                if (this.f_gameStartTimeHelper.isTimeTNT_0()) {
                    if (JR.instanceOf(l_displayable, "HighScoreTextBox")) {
                        l_menuListener := l_displayable
                        l_menuListener.close_0()
                    }
                    this.stopGameCanvasRunnableInterface_0()
                    this.f_gameMidletStateFactory.setCurrentGameState_1(this.f_gameStateFactory.f_NO_GAME_STATE)
                    this.setDemo_0()
                }
            } else if ((JR.eq(l_command, this.f_myCommandsFactory.f_RESUME_COMMAND))) {
                this.unPauseAppBackground_1(false)
            } else if ((JR.eq(l_command, this.f_myCommandsFactory.f_PAUSE_COMMAND))) {
                this.pauseAppBackground_1(false)
            } else if ((JR.eq(l_command, this.f_myCommandsFactory.f_SET_DISPLAYABLE))) {
                this.pauseAppBackground_1(false)
                this.setDisplay_1(l_displayable)
            } else if ((JR.eq(l_command, l_gameCommandsFactory.f_SET_MENU_DISPLAYABLE))) {
                this.pauseAppBackground_1(false)
                l_menuListener := l_displayable
                l_menuListener.open_0()
                this.setDisplay_1(l_displayable)
            } else if ((JR.eq(l_command, l_gameCommandsFactory.f_START_TRACE))) {
                this.f_debugInterface.start_0()
                l_gameCanvas := l_allbinaryGameCanvasRunnableInterface
                l_gameCanvas.addCommand_1(l_gameCommandsFactory.f_STOP_TRACE)
                l_gameCanvas.removeCommand_1(l_gameCommandsFactory.f_START_TRACE)
            } else if ((JR.eq(l_command, l_gameCommandsFactory.f_STOP_TRACE))) {
                this.pauseAppBackground_1(false)
                this.f_debugInterface.stop_0()
                this.unPauseAppBackground_1(false)
                l_gameCanvas := l_allbinaryGameCanvasRunnableInterface
                l_gameCanvas.addCommand_1(l_gameCommandsFactory.f_START_TRACE)
                l_gameCanvas.removeCommand_1(l_gameCommandsFactory.f_STOP_TRACE)
            } else if ((JR.eq(l_command, l_gameCommandsFactory.f_DEFAULT_OPTIONS))) {
                l_tempDisplayable := l_displayable
                if (JR.instanceOf(l_tempDisplayable, "GameOptionsForm")) {
                    GameFeatureFormUtil.getInstance_0().setDefault_1(l_tempDisplayable)
                }
            } else if ((JR.eq(l_command, GameInputMappingInstructionsCanvas.f_DISPLAY))) {
                l_tempDisplayable := l_displayable
                if (JR.instanceOf(l_tempDisplayable, "GameInputMappingCanvas")) {
                    l_gameInputMappingCanvas := l_tempDisplayable
                    l_gameInputMappingCanvas.update_0()
                }
                this.commandAction_2(l_gameCommandsFactory.f_SET_MENU_DISPLAYABLE, this.getInputMappingInstructionsCanvas_0())
            } else if (HighScoreCommandsFactory.getInstance_0().isHighScoreCommand_1(l_command)) {
                l_tempDisplayable := l_displayable
                if (JR.instanceOf(l_tempDisplayable, "HighScoresCanvas")) {
                    l_highScoresCanvas := l_tempDisplayable
                    l_highScoresCanvas.updateCommand_1(l_command)
                }
            } else if ((JR.eq(l_command, HighScoreCommands.getInstance_0().f_DISPLAY))) {
                this.commandAction_2(l_gameCommandsFactory.f_SET_MENU_DISPLAYABLE, this.createHighScoresCanvas_0())
            } else if ((JR.eq(l_command, GameInputMappingInstructionsCanvas.f_CLOSE))) {
                l_menuListener := l_displayable
                l_menuListener.close_0()
                this.commandAction_2(GameInputMappingCanvas.f_DISPLAY, NullCanvas.f_NULL_CANVAS)
            } else if ((JR.eq(l_command, GameInputMappingCanvas.f_DISPLAY))) {
                if (J2MEUtil.isHTML_0()) {
                    this.pauseAppBackground_1(false)
                }
                this.commandAction_2(l_gameCommandsFactory.f_SET_MENU_DISPLAYABLE, this.getInputMappingCanvas_0())
            } else if ((JR.eq(l_command, GameInputMappingCanvas.f_DEFAULT))) {
                l_tempDisplayable := l_displayable
                if (JR.instanceOf(l_tempDisplayable, "GameInputMappingCanvas")) {
                    l_gameInputMappingCanvas := l_tempDisplayable
                    l_gameInputMappingCanvas.setDefault_0()
                }
            } else if ((JR.eq(l_command, InGameOptionsForm.f_DISPLAY))) {
                this.pauseAppBackground_1(false)
                l_progressCanvas := ProgressCanvasFactory.getInstance_0()
                l_progressCanvas.addNormalPortion_2(50, "In Game Options")
                l_layerManager := this.createGameLayerManager_0()
                l_inGameOptionsFormFactory := InGameOptionsFormFactory.getInstance_0()
                l_inGameOptionsFormFactory.init_5(this, InGameFeatures().jinit_InGameFeatures_0(), "Options In Game", l_layerManager.getBackgroundBasicColor_0(), l_layerManager.getForegroundBasicColor_0())
                l_inGameOptionsForm := l_inGameOptionsFormFactory.get_0()
                l_inGameOptionsForm.setItemStateListener_1(l_allbinaryGameCanvasRunnableInterface)
                this.commandAction_2(l_gameCommandsFactory.f_SET_MENU_DISPLAYABLE, l_inGameOptionsForm)
            } else if ((JR.eq(l_command, InGameOptionsForm.f_DEFAULT))) {
                l_inGameOptionsForm := InGameOptionsFormFactory.getInstance_0().get_0()
                GameFeatureFormUtil.getInstance_0().setDefault_1(l_inGameOptionsForm)
            } else if ((JR.eq(l_command, l_gameCommandsFactory.f_DISPLAY_OPTIONS))) {
                AllBinaryMediaManager.setMuted_1(true)
                this.stopAll_0()
                l_mainFeatureFactory := MainFeatureFactory.getInstance_0()
                this.f_isFullScreen := this.f_features.isFeature_1(l_mainFeatureFactory.f_FULL_SCREEN)
                ResizableListenerHandler.getInstance_0().fireEvent_1(true)
                this.setResized_1(false)
                this.commandAction_2(l_gameCommandsFactory.f_SET_MENU_DISPLAYABLE, this.getGameOptionsForm_0())
            } else if ((JR.eq(l_command, l_gameCommandsFactory.f_CLOSE_OPTIONS))) {
                ResizableListenerHandler.getInstance_0().fireEvent_1(false)
                this.commandAction_2(l_gameCommandsFactory.f_CLOSE_AND_SHOW_GAME_CANVAS, l_displayable)
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Close isFullScreen/change: ")
                l_stringBuffer.appendboolean_1(this.f_isFullScreen)
                l_stringBuffer.appendboolean_1(this.f_fullScreenUtil.isScreenChange_1(this.f_isFullScreen))
                l_stringBuffer.append_1(" isResized: ")
                l_stringBuffer.appendboolean_1(this.isResized_0())
                PreLogUtil.put_3(l_stringBuffer.toString_0(), this, this.f_COMMAND_ACTION)
                if ((this.isResized_0() || this.f_fullScreenUtil.isScreenChange_1(this.f_isFullScreen))) {
                    this.updateFullScreen_0()
                }
                AllBinaryMediaManager.setMuted_1(false)
            } else if ((JR.eq(l_command, l_gameCommandsFactory.f_DISPLAY_LOAD_FORM))) {
                this.pauseAppBackground_1(false)
                l_keyValuePersistance := GamePersistanceSingleton.getInstance_0()
                l_keyValuePersistance.clear_0()
                l_keyValuePersistance.loadAll_1(this.f_abeClientInformation)
                if ((JR.eq(this.getLoadGameForm_0(), CommandForm.getNullCommandForm_0()))) {
                    l_layerManager := this.createGameLayerManager_0()
                    this.setLoadGameForm_1(LoadGameForm().jinit_LoadGameForm_4(this, "Load Game", l_layerManager.getBackgroundBasicColor_0(), l_layerManager.getForegroundBasicColor_0()))
                } else {
                    this.getLoadGameForm_0().update_0()
                }
                this.commandAction_2(l_gameCommandsFactory.f_SET_MENU_DISPLAYABLE, this.getLoadGameForm_0())
            } else if ((JR.eq(l_command, l_gameCommandsFactory.f_LOAD_FILE))) {
                l_loadGameForm := this.getLoadGameForm_0()
                l_index := l_loadGameForm.getSelectedId_0()
                if ((l_index != JR.i32(-(1)))) {
                    l_keyValuePersistance := GamePersistanceSingleton.getInstance_0()
                    this.setStartStateHashtable_1(l_keyValuePersistance.get_1(l_index))
                    l_menuListener := this.getLoadGameForm_0()
                    l_menuListener.close_0()
                    PreLogUtil.put_3(BasicMotionGesturesHandler.getInstance_0().toString_0(), this, this.f_COMMAND_ACTION)
                    this.commandAction_2(l_gameCommandsFactory.f_START_COMMAND, NullCanvas.f_NULL_CANVAS)
                    PreLogUtil.put_3(BasicMotionGesturesHandler.getInstance_0().toString_0(), this, this.f_COMMAND_ACTION)
                }
            } else if ((JR.eq(l_command, l_gameCommandsFactory.f_DELETE_FILE))) {
                l_loadGameForm := this.getLoadGameForm_0()
                l_index := l_loadGameForm.getSelectedText_0()
                if ((l_index != JR.i32(-(1)))) {
                    l_keyValuePersistance := GamePersistanceSingleton.getInstance_0()
                    l_keyValuePersistance.delete_2(this.f_abeClientInformation, l_index)
                    l_keyValuePersistance.clear_0()
                    l_keyValuePersistance.loadAllSize_2(this.f_abeClientInformation, 1)
                    this.getLoadGameForm_0().update_0()
                }
            } else if ((JR.eq(l_command, l_gameCommandsFactory.f_SAVE))) {
                l_keyValuePersistance := GamePersistanceSingleton.getInstance_0()
                this.pauseAppBackground_1(false)
                l_keyValuePersistance.save_2(this.f_abeClientInformation, this.getCurrentStateHashtable_0())
                this.unPauseAppBackground_1(false)
            } else if ((JR.eq(l_command, HighScoreUtil.f_SUBMIT_TEXTBOX_COMMAND))) {
                this.f_logUtil.putF_3("Submitted Score", this, this.f_COMMAND_ACTION)
                if (JR.instanceOf(l_displayable, "HighScoreTextBox")) {
                    l_highScoreTextBox := l_displayable
                    l_highScoreTextBox.f_submitted := true
                }
                l_allbinaryGameCanvasRunnableInterface.setHighScoreSubmitted_1(true)
                this.commandAction_2(l_gameCommandsFactory.f_CLOSE_AND_SHOW_GAME_CANVAS, l_displayable)
            } else if ((JR.eq(l_command, l_gameCommandsFactory.f_DISPLAY_ABOUT))) {
                this.f_aboutCommandProcessor.process_3(this, l_gameCommandsFactory.f_SET_MENU_DISPLAYABLE, this.getAboutCanvas_0())
            } else if ((JR.eq(l_command, l_gameCommandsFactory.f_OPEN_WEB_URL))) {
                this.f_webCommandProcessor.process_3(this, l_gameCommandsFactory.f_OPEN_WEB_URL, NullCanvas.f_NULL_CANVAS)
            } else if ((JR.eq(l_command, l_gameCommandsFactory.f_TOGGLE_KEYBOARD))) {
                l_virtualKeyboardEventHandler := VirtualKeyboardEventHandler.getInstance_0()
                l_virtualKeyboardEventHandler.fireEvent_1(l_virtualKeyboardEventHandler.f_SHOW_EVENT)
            } else if ((this.f_tsUtil.compareTo_2(l_command.getLabel_0(), l_gameCommandsFactory.f_TOGGLE_FULLSCREEN.getLabel_0()) == 0)) {
                l_mainFeatureFactory := MainFeatureFactory.getInstance_0()
                l_isFullScreen := this.f_features.isFeature_1(l_mainFeatureFactory.f_FULL_SCREEN)
                if (l_isFullScreen) {
                    this.f_features.removeDefault_1(l_mainFeatureFactory.f_FULL_SCREEN)
                } else {
                    this.f_features.addDefault_1(l_mainFeatureFactory.f_FULL_SCREEN)
                }
                this.updateFullScreen_0()
            }
        } catch Any as jcaughtN104704e {
            jcaughtN104704 := JR.caught(jcaughtN104704e)
            if (JR.instanceOf(jcaughtN104704, "Exception")) {
                l_e := jcaughtN104704
            this.f_logUtil.put_4(StringMaker().jinit_StringMaker_0().append_1(this.f_commonStrings.f_EXCEPTION_LABEL).append_1(l_command.getLabel_0()).toString_0(), this, this.f_midletStrings.f_COMMAND_ACTION, l_e)
            if ((!JR.eq(l_command, GameCommandsFactory.getInstance_0().f_EXIT_COMMAND))) {
                this.exitProgress_1(false)
            }
            } else {
                throw jcaughtN104704
            }
        }
    }
    updateFullScreen_0() {
        l_mainFeatureFactory := MainFeatureFactory.getInstance_0()
        l_isFullScreen := this.f_features.isFeature_1(l_mainFeatureFactory.f_FULL_SCREEN)
        l_displayable := this.getDisplay_0().getCurrent_0()
        if (JR.instanceOf(l_displayable, "Canvas")) {
            l_canvas := l_displayable
            l_canvas.setFullScreenMode_1(l_isFullScreen)
        }
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    getInputMappingInstructionsCanvas_0() {
        return GameInputMappingInstructionsCanvas().jinit_GameInputMappingInstructionsCanvas_2(this, this.createGameLayerManager_0())
    }
    getInputMappingCanvas_0() {
        return GameInputMappingCanvas().jinit_GameInputMappingCanvas_4(this.f_abeClientInformation, this, this.createGameLayerManager_0(), this.getHelpPaintable_0())
    }
    getAboutCanvas_0() {
        return BasicPaintablesCanvas().jinit_BasicPaintablesCanvas_4(this, CanvasStrings.getInstance_0().f_ABOUT, this.createGameLayerManager_0(), AboutPaintableFactory.getInstance_0().f_paintableArray)
    }
    getHelpPaintable_0() {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    createHighScoresCanvas_0() {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    startGameCanvasRunnableInterface_0() {
        l_threadFactoryUtil := ThreadFactoryUtil.getInstance_0()
        this.f_thread := l_threadFactoryUtil.getInstanceGameCanvasRunnable_1(this.f_allbinaryGameCanvasRunnableInterface)
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Thread Priority: ").appendint_1(this.f_thread.getPriority_0()).toString_0(), this, "startGameCanvasRunnableInterface")
        this.f_allbinaryGameCanvasRunnableInterface.setThread_1(this.f_thread)
        l_threadFactoryUtil.start_1(this.f_thread)
    }
    stopGameCanvasRunnableInterface_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_gameStrings.f_STOP_GAME_CANVAS_RUNNABLE_INTERFACE)
        GameNotificationEventHandler.getInstance_0().removeAllListeners_0()
        ColorChangeEventHandler.getInstance_0().removeAllListeners_0()
        GameEventHandlerUtil.removeAllListeners_0()
        l_gameCanvasRunnableInterface := this.f_allbinaryGameCanvasRunnableInterface
        if ((!JR.eq(l_gameCanvasRunnableInterface, NullGameCanvasRunnable.f_NULL_GAME_CANVAS_RUNNABLE))) {
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Set Running False: ").append_1(l_gameCanvasRunnableInterface.toString_0()).toString_0(), this, this.f_gameStrings.f_STOP_GAME_CANVAS_RUNNABLE_INTERFACE)
            l_gameCanvasRunnableInterface.setRunning_1(false)
        } else {
            this.f_logUtil.putF_3("StopGame - Could Not Stop", this, this.f_gameStrings.f_STOP_GAME_CANVAS_RUNNABLE_INTERFACE)
        }
        ThreadUtil.getInstance_0().join_1(this.f_thread)
        l_progressCanvas := ProgressCanvasFactory.getInstance_0()
        if (this.f_features.isFeature_1(MainFeatureFactory.getInstance_0().f_LOAD_ALL)) {
            l_progressCanvas.addNormalPortion_2(50, "Stopped Game Runnable")
        } else {
            l_progressCanvas.addNormalPortion_2(50, "Stopped Main Runnable")
        }
        this.f_logUtil.putF_3(this.f_commonStrings.f_END, this, this.f_gameStrings.f_STOP_GAME_CANVAS_RUNNABLE_INTERFACE)
    }
    getGameCanvasRunnableInterface_0() {
        return this.f_allbinaryGameCanvasRunnableInterface
    }
    setGameCanvasRunnableInterface_1(l_gameCanvasRunnableInterface) {
        this.f_allbinaryGameCanvasRunnableInterface := l_gameCanvasRunnableInterface
    }
    createGameLayerManager_0() {
        l_gameInfo := GameInfo().jinit_GameInfo_5(GameTypeFactory.getInstance_0().f_SINGLE_PLAYER, GameMode.f_SERVER, PlayerTypesFactory.getInstance_0().f_PLAYER_TYPE_ONE, 1, 1)
        return AllBinaryGameLayerManager().jinit_AllBinaryGameLayerManager_3(this.f_basicColorFactory.f_BLACK, this.f_basicColorFactory.f_WHITE, l_gameInfo)
    }
    getGameOptionsForm_0() {
        l_layerManager := this.createGameLayerManager_0()
        return GameOptionsFormFactory.getInstance_0().init_4(this, "Game Options", l_layerManager.getBackgroundBasicColor_0(), l_layerManager.getForegroundBasicColor_0())
    }
    save_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_SAVE)
        l_hashtable := this.getCurrentStateHashtable_0()
        GamePersistanceSingleton.getInstance_0().save_2(this.f_abeClientInformation, l_hashtable)
    }
    getCurrentStateHashtable_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "getCurrentStateHashtable")
        l_hashtable := StdUtil.getInstance_0().createHashtable_0()
        if ((!JR.eq(this.f_allbinaryGameCanvasRunnableInterface, NullGameCanvasRunnable.f_NULL_GAME_CANVAS_RUNNABLE))) {
            l_currentHashtable := this.f_allbinaryGameCanvasRunnableInterface.getCurrentStateHashtable_0()
            l_enumeration := l_currentHashtable.keys_0()
            l_key := JNull
            while (this.f_enumerationUtil.hasMoreElements_1(l_enumeration)) {
                l_key := this.f_enumerationUtil.nextElement_1(l_enumeration)
                l_hashtable.put_2(l_key, l_currentHashtable.get_1(l_key))
            }
        }
        return l_hashtable
    }
    setLoadGameForm_1(l_loadGameForm) {
        this.f_loadGameForm := l_loadGameForm
    }
    getLoadGameForm_0() {
        return this.f_loadGameForm
    }
    setResized_1(l_resized) {
        this.f_resized := l_resized
    }
    isResized_0() {
        return this.f_resized
    }
    isDemoLoading_0() {
        if (this.f_startedBefore) {
            return false
        }
        l_displayable := this.getDisplay_0().getCurrent_0()
        if (JR.instanceOf(l_displayable, "DemoCanvas")) {
            l_demoCanvas := l_displayable
            if (l_demoCanvas.isDemoLoading_0()) {
                return true
            }
        }
        return false
    }
}


