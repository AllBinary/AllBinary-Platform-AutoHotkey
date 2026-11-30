; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.hud.basic

class PlayerGameNotificationHud extends GameNotificationHud {
    static jinterfaces := " UpdateMyFontInterface "
    f_gameTickTimeDelayHelper := JNull
    f_EMPTY_STRING := JNull
    f_displayInfo := JNull
    f_timeDelayHelper := JNull
    f_circularIndexUtil := JNull
    f_gameNotification := JNull
    f_permanentGameNotification := JNull
    f_setAndRemoveProcessor := JNull
    f_nextUnremoveableProcessor := JNull
    f_processor := JNull
    f_PERMANENT_GAME_NOTIFICATION := JNull
    f_lastString := JNull
    f_string := JNull
    f_point := JNull
    f_width := 0

    initFields_PlayerGameNotificationHud() {
        this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory.getInstance_0()
        this.f_EMPTY_STRING := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_displayInfo := DisplayInfoSingleton.getInstance_0()
        this.f_timeDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(0)
        this.f_gameNotification := GameNotification().jinit_GameNotification_0()
        this.f_permanentGameNotification := GameNotification().jinit_GameNotification_0()
        this.f_setAndRemoveProcessor := SetAndRemoveProcessor().jinit_SetAndRemoveProcessor_1(this)
        this.f_nextUnremoveableProcessor := NextUnremoveableProcessor().jinit_NextUnremoveableProcessor_1(this)
        this.f_processor := Processor.getInstance_0()
        this.f_PERMANENT_GAME_NOTIFICATION := "Permanent Game Notification: "
        this.f_lastString := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_string := this.f_EMPTY_STRING
        this.f_point := CustomGPoint.f_NULL_CUSTOM_POINT
    }
    jinit_PlayerGameNotificationHud_4(l_location, l_direction, l_bufferZone, l_basicColor) {
        this.jinit_GameNotificationHud_4(l_location, l_direction, l_bufferZone, l_basicColor)
        this.initFields_PlayerGameNotificationHud()
        this.f_circularIndexUtil := CircularIndexUtil.createInstance_1(0)
        l_gameNotificationEventHandler := GameNotificationEventHandler.getInstance_0()
        l_gameNotificationEventHandler.removeAllListeners_0()
        l_gameNotificationEventHandler.addListenerInterface_1(this)
        return this
    }
    updateMeasurement_1(l_graphics) {
        try {
            super.updateMeasurement_1(l_graphics)
            l_font := l_graphics.getFont_0()
            this.f_width := l_font.stringWidth_1(this.f_string)
            this.f_processor.process_0()
            this.f_processor := Processor.getInstance_0()
        } catch Any as jcaughtN73970e {
            jcaughtN73970 := JR.caught(jcaughtN73970e)
            if (JR.instanceOf(jcaughtN73970, "Exception")) {
                l_e := jcaughtN73970
            l_logUtil := LogUtil.getInstance_0()
            l_commonStrings := CommonStrings.getInstance_0()
            l_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_UPDATE, l_e)
            } else {
                throw jcaughtN73970
            }
        }
    }
    getPoint_2(l_x, l_y) {
        this.f_point := CustomGPoint.getInstance3_2(0, 0)
        this.f_point.setX_1(l_x)
        this.f_point.setY_1(l_y)
        return this.f_point
    }
    add_4(l_string, l_seconds, l_basicColor, l_permanent) {
        if (l_permanent.booleanValue_0()) {
            if ((!JR.eq(this.f_lastString, l_string))) {
                this.f_lastString := l_string
                this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_PERMANENT_GAME_NOTIFICATION).append_1(l_string).toString_0(), this, this.f_commonStrings.f_ADD)
            }
            this.f_permanentGameNotification.add_3(l_string, l_seconds, l_basicColor)
            this.f_circularIndexUtil.setSize_1(this.f_permanentGameNotification.getSize_0())
        } else {
            this.f_gameNotification.add_3(l_string, l_seconds, l_basicColor)
        }
    }
    processTick_0() {
        if (this.f_timeDelayHelper.isTime_1(this.f_gameTickTimeDelayHelper.f_startTime)) {
            l_gameAdState := GameAdStateFactory.getInstance_0().getCurrentInstance_0()
            if (l_gameAdState.isShowingAtLocation_1(this.getLocation_0())) {
                this.f_offsetY := JR.i32(-(54))
            } else {
                this.f_offsetY := 0
            }
            if ((this.f_gameNotification.getSize_0() > 0)) {
                this.setAndRemove_0()
            } else if ((this.f_permanentGameNotification.getSize_0() > 0)) {
                this.setNextUnremoveable_0()
            } else {
                this.f_string := this.f_EMPTY_STRING
            }
        }
    }
    setAndRemove_0() {
        this.f_string := this.f_gameNotification.f_stringList.removeAt_1(0)
        this.f_processor := this.f_setAndRemoveProcessor
    }
    setAndRemoveProcess_0() {
        this.setX_1(((JR.i32(this.f_displayInfo.getLastWidth_0() - this.f_width)) >> ((1) & 31)))
        this.f_point.setX_1(this.getX_0())
        this.f_point.setY_1(this.getY_0())
        l_time := this.f_gameNotification.f_timeList.removeAt_1(0)
        l_iTime := JR.i32(l_time.intValue_0() * 1000)
        if ((l_iTime == 0)) {
            l_iTime := 500
        }
        this.f_timeDelayHelper.f_delay := l_iTime
        this.setBasicColorP_1(this.f_gameNotification.f_colorList.removeAt_1(0))
    }
    setNextUnremoveable_0() {
        l_index := this.f_circularIndexUtil.getIndex_0()
        this.f_string := this.f_permanentGameNotification.f_stringList.f_objectArray[l_index + 1]
        this.f_processor := this.f_nextUnremoveableProcessor
    }
    setNextUnremoveableProcess_0() {
        l_index := this.f_circularIndexUtil.getIndex_0()
        this.setX_1(((JR.i32(this.f_displayInfo.getLastWidth_0() - this.f_width)) >> ((1) & 31)))
        this.f_point.setX_1(this.getX_0())
        this.f_point.setY_1(this.getY_0())
        l_time := this.f_permanentGameNotification.f_timeList.f_objectArray[l_index + 1]
        this.f_timeDelayHelper.f_delay := JR.i32(l_time.intValue_0() * 1000)
        this.setBasicColorP_1(this.f_permanentGameNotification.f_colorList.f_objectArray[l_index + 1])
        this.f_circularIndexUtil.next_0()
    }
    clear_0() {
        this.f_gameNotification.clear_0()
        this.f_permanentGameNotification.clear_0()
    }
    paint_1(l_graphics) {
        this.f_myFontProcessor.process_1(l_graphics)
        super.paintString_2(l_graphics, this.f_string)
    }
}


