; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class ImmediateCommandFormInputProcessor extends CommandFormInputProcessor {
    f_timeHelper := JNull
    f_gameCommandCanvas := JNull

    initFields_ImmediateCommandFormInputProcessor() {
        this.f_timeHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(25)
    }
    jinit_ImmediateCommandFormInputProcessor_4(l_gameKeyEventList, l_playerInputId, l_gameCommandCanvas, l_form) {
        this.jinit_CommandFormInputProcessor_4(l_gameKeyEventList, l_playerInputId, l_gameCommandCanvas, l_form)
        this.initFields_ImmediateCommandFormInputProcessor()
        this.f_gameCommandCanvas := l_gameCommandCanvas
        return this
    }
    onPressGameKeyEvent_1(l_gameKeyEvent) {
        try {
            super.onPressGameKeyEvent_1(l_gameKeyEvent)
            if (this.f_timeHelper.isTimeTNT_0()) {
                this.processInputList_0()
                this.f_gameCommandCanvas.f_repaintBehavior.onChangeRepaint_1(this.getCanvas_0())
            }
        } catch Any as jcaughtN80470e {
            jcaughtN80470 := JR.caught(jcaughtN80470e)
            if (JR.instanceOf(jcaughtN80470, "Exception")) {
                l_e := jcaughtN80470
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_gameInputStrings.f_ON_PRESS_GAME_KEY, l_e)
            } else {
                throw jcaughtN80470
            }
        }
    }
    onDownGameKeyEvent_1(l_gameKeyEvent) {
        try {
            super.onDownGameKeyEvent_1(l_gameKeyEvent)
            if (this.f_timeHelper.isTimeTNT_0()) {
                this.processInputList_0()
                this.f_gameCommandCanvas.f_repaintBehavior.onChangeRepaint_1(this.getCanvas_0())
            }
        } catch Any as jcaughtN80768e {
            jcaughtN80768 := JR.caught(jcaughtN80768e)
            if (JR.instanceOf(jcaughtN80768, "Exception")) {
                l_e := jcaughtN80768
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_gameInputStrings.f_ON_DOWN_GAME_KEY, l_e)
            } else {
                throw jcaughtN80768
            }
        }
    }
    onUpGameKeyEvent_1(l_gameKeyEvent) {
        try {
            super.onUpGameKeyEvent_1(l_gameKeyEvent)
            if (this.f_timeHelper.isTimeTNT_0()) {
                this.processInputList_0()
                this.f_gameCommandCanvas.f_repaintBehavior.onChangeRepaint_1(this.getCanvas_0())
            }
        } catch Any as jcaughtN81066e {
            jcaughtN81066 := JR.caught(jcaughtN81066e)
            if (JR.instanceOf(jcaughtN81066, "Exception")) {
                l_e := jcaughtN81066
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_gameInputStrings.f_ON_UP_GAME_KEY, l_e)
            } else {
                throw jcaughtN81066
            }
        }
    }
    onMotionGestureEvent_1(l_motionGestureEvent) {
        try {
            super.onMotionGestureEvent_1(l_motionGestureEvent)
            if (this.f_timeHelper.isTimeTNT_0()) {
                this.processInputList_0()
                this.f_gameCommandCanvas.f_repaintBehavior.onChangeRepaint_1(this.getCanvas_0())
            }
        } catch Any as jcaughtN81364e {
            jcaughtN81364 := JR.caught(jcaughtN81364e)
            if (JR.instanceOf(jcaughtN81364, "Exception")) {
                l_e := jcaughtN81364
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "onMotionGestureEvent", l_e)
            } else {
                throw jcaughtN81364
            }
        }
    }
}


