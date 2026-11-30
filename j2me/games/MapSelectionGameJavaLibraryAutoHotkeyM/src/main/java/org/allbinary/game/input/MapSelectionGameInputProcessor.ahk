; Generated Code Do Not Modify
; package org.allbinary.game.input

class MapSelectionGameInputProcessor extends Processor {
    static jinterfaces := " GameInputProcessorInterface PlayerGameInputCompositeInterface "
    f_logUtil := JNull
    f_gameCanvas := JNull
    f_raceTrackGeographicMapInterfaceFactoryInterface := JNull
    f_preGameSelectorPaintable := JNull
    f_inputTimeHelper := JNull
    f_playerGameInput := JNull
    f_lockedIndex := 0
    f_abRunnable := JNull

    initFields_MapSelectionGameInputProcessor() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_inputTimeHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(650)
        this.f_abRunnable := MapSelectionGameInputProcessor_MapSelectionRunnable().jinit_MapSelectionGameInputProcessor_MapSelectionRunnable_1(this)
    }
    jinit_MapSelectionGameInputProcessor_4(l_gameCanvas, l_raceTrackGeographicMapInterfaceFactoryInterface, l_mapSelectorPaintable, l_lockedIndex) {
        this.jinit_Processor_0()
        this.initFields_MapSelectionGameInputProcessor()
        this.f_gameCanvas := l_gameCanvas
        this.f_raceTrackGeographicMapInterfaceFactoryInterface := l_raceTrackGeographicMapInterfaceFactoryInterface
        this.f_preGameSelectorPaintable := l_mapSelectorPaintable
        this.f_playerGameInput := GameInputProcessorComposite().jinit_GameInputProcessorComposite_2("Map Selection", this)
        this.f_lockedIndex := l_lockedIndex
        return this
    }
    process_0() {
        this.getPlayerGameInput_0().update_0()
    }
    onInput_1(l_list) {
        l_size := l_list.size_0()
        l_index := 0
        jforN85970 := true
        while ((jforN85970 ? (jforN85970 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_anyType := l_list.get_1(l_index)
            l_key := GameKeyEventUtil.getKey_1(l_anyType)
            if (((((JR.eq(l_key, Canvas.f_LEFT)) || (JR.eq(l_key, Canvas.f_RIGHT))) || (JR.eq(l_key, Canvas.f_UP))) || (JR.eq(l_key, Canvas.f_DOWN)))) {
                if (this.f_inputTimeHelper.isTimeTNT_0()) {
                    SecondaryPlayerQueueFactory.getInstance_0().add_1(SelectSound.getInstance_0())
                    this.f_preGameSelectorPaintable.getPreGameSelectionForm_0().processInputKey_1(l_key)
                    break
                }
            } else if ((l_key == Canvas.f_KEY_NUM0)) {
                l_selectedIndex := this.f_preGameSelectorPaintable.getPreGameSelectionForm_0().getSelectedIndex_0()
                if (((l_selectedIndex < this.f_lockedIndex) || (!LockedUtil.getInstance_0().isLocked_0()))) {
                    if ((!this.f_abRunnable.isRunning_0())) {
                        this.f_abRunnable.setRunning_1(true)
                        ThreadObjectUtil.getInstance_0().processThread_1(this.f_abRunnable)
                    }
                    break
                } else {
                    LockedFeatureNotificationUtil.getInstance_0().fire_0()
                }
            }
            l_list.clear_0()
        }
    }
    processInput_1(l_layerManager) {
    }
    initInputProcessors_0() {
    }
    getName_0() {
        return this.toString_0()
    }
    getPlayerGameInput_0() {
        return this.f_playerGameInput
    }
}

class MapSelectionGameInputProcessor_MapSelectionRunnable extends ABRunnable {
    f_inputProcessor := JNull

    initFields_MapSelectionGameInputProcessor_MapSelectionRunnable() {
    }
        jinit_MapSelectionGameInputProcessor_MapSelectionRunnable_1(l_inputProcessor) {
            this.jinit_ABRunnable_0()
            this.initFields_MapSelectionGameInputProcessor_MapSelectionRunnable()
            this.f_inputProcessor := l_inputProcessor
            return this
        }
        run_0() {
            try {
                this.setRunning_1(true)
                SecondaryPlayerQueueFactory.getInstance_0().add_1(SelectSound.getInstance_0())
                l_track := JR.i32(this.f_inputProcessor.f_preGameSelectorPaintable.getPreGameSelectionForm_0().getSelectedIndex_0() + 1)
                l_wave := this.f_inputProcessor.f_raceTrackGeographicMapInterfaceFactoryInterface.getFirstWaveWithTrack_1(l_track)
                this.f_inputProcessor.f_gameCanvas.getLayerManager_0().getGameInfo_0().setCurrentLevel_1(l_wave)
                this.f_inputProcessor.f_gameCanvas.buildGameInit_1(false)
                GameKeyEventHandler.getInstance_0().removeListener_1(this.f_inputProcessor.getPlayerGameInput_0())
                this.setRunning_1(false)
            } catch Any as jcaughtN84908e {
                jcaughtN84908 := JR.caught(jcaughtN84908e)
                if (JR.instanceOf(jcaughtN84908, "Exception")) {
                    l_e := jcaughtN84908
                this.setRunning_1(false)
                l_logUtil := LogUtil.getInstance_0()
                l_commonStrings := CommonStrings.getInstance_0()
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
                } else {
                    throw jcaughtN84908
                }
            }
        }
}


