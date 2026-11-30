; Generated Code Do Not Modify
; package org.allbinary.game.input

class PreGameSelectionGameInputProcessor extends Processor {
    static jinterfaces := " GameInputProcessorInterface PlayerGameInputCompositeInterface "
    f_logUtil := JNull
    f_gameCanvas := JNull
    f_preGameSelectorPaintable := JNull
    f_inputTimeHelper := JNull
    f_nextGameState := JNull
    f_playerGameInput := JNull
    f_lockedIndex := 0
    f_abRunnable := JNull

    initFields_PreGameSelectionGameInputProcessor() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_inputTimeHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(650)
        this.f_abRunnable := PreGameSelectionGameInputProcessor_PreGameSelectionRunnable().jinit_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable_1(this)
    }
    jinit_PreGameSelectionGameInputProcessor_4(l_gameCanvas, l_preGameSelectorPaintable, l_nextGameState, l_lockedIndex) {
        this.jinit_Processor_0()
        this.initFields_PreGameSelectionGameInputProcessor()
        this.f_gameCanvas := l_gameCanvas
        this.f_preGameSelectorPaintable := l_preGameSelectorPaintable
        this.f_nextGameState := l_nextGameState
        this.f_playerGameInput := GameInputProcessorComposite().jinit_GameInputProcessorComposite_2("Pre Game Selection", this)
        this.f_lockedIndex := l_lockedIndex
        return this
    }
    process_0() {
        this.getPlayerGameInput_0().update_0()
    }
    onInput_1(l_list) {
        l_size := l_list.size_0()
        l_index := 0
        jforN85188 := true
        while ((jforN85188 ? (jforN85188 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_anyType := l_list.get_1(l_index)
            l_key := GameKeyEventUtil.getKey_1(l_anyType)
            if (((((JR.eq(l_key, Canvas.f_LEFT)) || (JR.eq(l_key, Canvas.f_RIGHT))) || (JR.eq(l_key, Canvas.f_UP))) || (JR.eq(l_key, Canvas.f_DOWN)))) {
                if (this.f_inputTimeHelper.isTimeTNT_0()) {
                    SecondaryPlayerQueueFactory.getInstance_0().add_1(SelectSound.getInstance_0())
                    this.getPreGameSelectorPaintable_0().getPreGameSelectionForm_0().processInputKey_1(l_key)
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
        }
        l_list.clear_0()
    }
    getPreGameSelectorPaintable_0() {
        return this.f_preGameSelectorPaintable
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

class PreGameSelectionGameInputProcessor_PreGameSelectionRunnable extends ABRunnable {
    f_inputProcessor := JNull

    initFields_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable() {
    }
        jinit_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable_1(l_inputProcessor) {
            this.jinit_ABRunnable_0()
            this.initFields_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable()
            this.f_inputProcessor := l_inputProcessor
            return this
        }
        run_0() {
            try {
                this.setRunning_1(true)
                SecondaryPlayerQueueFactory.getInstance_0().add_1(SelectSound.getInstance_0())
                this.f_inputProcessor.f_gameCanvas.setGameState_1(this.f_inputProcessor.f_nextGameState)
                GameKeyEventHandler.getInstance_0().removeListener_1(this.f_inputProcessor.getPlayerGameInput_0())
                this.setRunning_1(false)
            } catch Any as jcaughtN84319e {
                jcaughtN84319 := JR.caught(jcaughtN84319e)
                if (JR.instanceOf(jcaughtN84319, "Exception")) {
                    l_e := jcaughtN84319
                this.setRunning_1(false)
                l_logUtil := LogUtil.getInstance_0()
                l_commonStrings := CommonStrings.getInstance_0()
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
                } else {
                    throw jcaughtN84319
                }
            }
        }
}


