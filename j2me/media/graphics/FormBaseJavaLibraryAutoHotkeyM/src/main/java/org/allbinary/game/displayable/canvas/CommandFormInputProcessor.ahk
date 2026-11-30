; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class CommandFormInputProcessor extends BasicMenuInputProcessor {
    f_MOTION_GESTURE_SOURCE_ID := 0
    f_CLICK_DELAY := 0
    f_clickTimeHelper := JNull
    f_DOUBLE_CLICK_DELAY := 0
    f_doubleClickTimeHelper := JNull
    f_isSingleKeyProcessing := false
    f_form := JNull
    f_hasPressed := false
    f_PROCESS_COMMAND := JNull
    f_NAME_LABEL := JNull

    initFields_CommandFormInputProcessor() {
        this.f_MOTION_GESTURE_SOURCE_ID := GameKeyEventFactory.getInstance_0().f_MOTION_GESTURE_SOURCE_ID
        this.f_CLICK_DELAY := 150
        this.f_clickTimeHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(this.f_CLICK_DELAY)
        this.f_DOUBLE_CLICK_DELAY := 1200
        this.f_doubleClickTimeHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(this.f_DOUBLE_CLICK_DELAY)
        this.f_isSingleKeyProcessing := InputFeatureFactory.getInstance_0().isSingleKeyProcessing_0()
        this.f_hasPressed := false
        this.f_PROCESS_COMMAND := "processCommand"
        this.f_NAME_LABEL := " ScrollSelectionForm: "
    }
    jinit_CommandFormInputProcessor_4(l_gameKeyEventList, l_playerInputId, l_gameCanvas, l_form) {
        this.jinit_BasicMenuInputProcessor_3(l_gameKeyEventList, l_playerInputId, l_gameCanvas)
        this.initFields_CommandFormInputProcessor()
        this.f_form := l_form
        return this
    }
    processInput_1(l_key) {
        if (((((JR.eq(l_key, Canvas.f_LEFT)) || (JR.eq(l_key, Canvas.f_RIGHT))) || (JR.eq(l_key, Canvas.f_UP))) || (JR.eq(l_key, Canvas.f_DOWN)))) {
            PrimaryPlayerQueueFactory.getInstance_0().add_1(SelectSound.getInstance_0())
            this.f_form.processInputKey_1(l_key)
            return 1
        } else if ((l_key == Canvas.f_FIRE)) {
            PrimaryPlayerQueueFactory.getInstance_0().add_1(SelectSound.getInstance_0())
            return this.processCommand_0()
        }
        return 0
    }
    processCommand_0() {
        l_commandCurrentSelectionForm := this.f_form
        l_command := l_commandCurrentSelectionForm.getSelectedCommand_0()
        this.f_logUtil.putF_3(l_command.toString_0(), this, this.f_PROCESS_COMMAND)
        l_features := Features.getInstance_0()
        l_openGLFeatureFactory := OpenGLFeatureFactory.getInstance_0()
        if (((SWTUtil.f_isSWT && l_features.isFeature_1(l_openGLFeatureFactory.f_OPENGL)) && (!JR.eq(l_command, GameCommandsFactory.getInstance_0().f_EXIT_COMMAND)))) {
            CommandRunnable().jinit_CommandRunnable_2(this, l_command).run_0()
        } else {
            PrimaryThreadPool.getInstance_0().runTask_1(CommandRunnable().jinit_CommandRunnable_2(this, l_command))
        }
        if ((JR.eq(l_command, GameCommandsFactory.getInstance_0().f_QUIT_COMMAND))) {
            return JR.i32(-(1))
        } else {
            return 1
        }
    }
    processInputList_0() {
        try {
            l_motionInputsIndex := this.processMotionInputs_0()
            l_list := this.getGameKeyEventList_0()
            l_size := l_list.size_0()
            l_key := 0
            l_gameKeyEvent := JNull
            l_index := 0
            jforN83529 := true
            while ((jforN83529 ? (jforN83529 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_gameKeyEvent := l_list.f_objectArray[l_index + 1]
                l_key := l_gameKeyEvent.getKey_0()
                if ((l_gameKeyEvent.getSourceId_0() != this.f_MOTION_GESTURE_SOURCE_ID)) {
                    if ((this.processInput_1(l_key) == 1)) {
                        break
                    }
                }
            }
            this.clear_0()
            if (((l_size > 0) || (l_motionInputsIndex >= 0))) {
                return 1
            } else {
                return JR.i32(-(1))
            }
        } catch Any as jcaughtN83331e {
            jcaughtN83331 := JR.caught(jcaughtN83331e)
            if (JR.instanceOf(jcaughtN83331, "Exception")) {
                l_e := jcaughtN83331
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_gameInputStrings.f_PROCESS_INPUT, l_e)
            return JR.i32(-(1))
            } else {
                throw jcaughtN83331
            }
        }
    }
    processMotionInputs_0() {
        l_lastIndex := JR.i32(this.f_motionGestureEventList.size_0() - 1)
        if ((l_lastIndex >= 0)) {
            l_motionGestureEvent := this.f_motionGestureEventList.f_objectArray[l_lastIndex + 1]
            this.processMotionInput_1(l_motionGestureEvent)
        }
        this.f_motionGestureEventList.clear_0()
        return l_lastIndex
    }
    processMotionInput_1(l_motionGestureEvent) {
        l_touchMotionGestureFactory := TouchMotionGestureFactory.getInstance_0()
        l_motionGestureInput := l_motionGestureEvent.getMotionGesture_0()
        if ((JR.eq(l_motionGestureInput, l_touchMotionGestureFactory.f_RELEASED))) {
            l_point := l_motionGestureEvent.getCurrentPoint_0()
            if (this.f_form.isInForm_1(l_point)) {
                l_index := this.f_form.getSelectedIndexForPoint_1(l_point)
                if ((l_index != JR.i32(-(1)))) {
                    PrimaryPlayerQueueFactory.getInstance_0().add_1(SelectSound.getInstance_0())
                    if ((l_index == this.f_form.getSelectedIndex_0())) {
                        if (this.f_clickTimeHelper.isTimeTNT_0()) {
                            this.processCommand_0()
                        }
                    } else {
                        this.f_form.setSelectedIndex_1(l_index)
                    }
                } else {
                }
            }
            if (this.f_hasPressed) {
                if ((!this.f_doubleClickTimeHelper.isTimeTNT_0())) {
                    this.f_logUtil.putF_3("Double Press", this, this.f_gameInputStrings.f_PROCESS_MOTION_INPUT)
                    this.processCommand_0()
                }
                this.f_doubleClickTimeHelper.f_delay := this.f_DOUBLE_CLICK_DELAY
                this.f_doubleClickTimeHelper.setStartTimeTNT_0()
            }
            this.f_hasPressed := false
        } else if ((JR.eq(l_motionGestureInput, l_touchMotionGestureFactory.f_PRESSED))) {
            this.f_doubleClickTimeHelper.f_delay := 0
            this.f_hasPressed := true
        }
    }
    toString_0() {
        return StringMaker().jinit_StringMaker_0().append_1(super.toString_0()).append_1(this.f_NAME_LABEL).append_1(this.f_form.toString_0()).toString_0()
    }
}


