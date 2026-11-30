; Generated Code Do Not Modify
; package org.allbinary.midlet

class AllBinaryMidlet extends MIDlet {
    static jinterfaces := " CommandListener "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_SET_DISPLAY := JNull
    f_SETTING_ := JNull
    f__DISPLAY_ := JNull
    f_SETTING_NO_TITLE := JNull
    f_hashtable := JNull
    f_midletDestroyed := false
    static f_NULL_ALLBINARY_MIDLET := JNull

    static __New() {
        if (this.Prototype.__Class != "AllBinaryMidlet")
            return
        AllBinaryMidlet.f_NULL_ALLBINARY_MIDLET := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_AllBinaryMidlet() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_SET_DISPLAY := "setDisplay"
        this.f_SETTING_ := "Setting: "
        this.f__DISPLAY_ := " Display: "
        this.f_SETTING_NO_TITLE := "Setting: No Title, Display: "
        this.f_hashtable := StdUtil.getInstance_0().createHashtable_0()
    }
    static getNullInstance_0() {
        if ((JR.eq(AllBinaryMidlet.f_NULL_ALLBINARY_MIDLET, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            AllBinaryMidlet.f_NULL_ALLBINARY_MIDLET := AllBinaryMidlet().jinit_AllBinaryMidlet_0()
        }
        return AllBinaryMidlet.f_NULL_ALLBINARY_MIDLET
    }
    jinit_AllBinaryMidlet_0() {
        this.jinit_MIDlet_0()
        this.initFields_AllBinaryMidlet()
        this.f_logUtil.putF_3(this.f_commonStrings.f_CONSTRUCTOR, this, "AllBinaryMidlet::AllBinaryMidlet")
        return this
    }
    setDisplay_1(l_newDisplay) {
        l_title := StringUtil.getInstance_0().f_EMPTY_STRING
        if ((!JR.eq(l_newDisplay, NullCanvas.f_NULL_CANVAS))) {
            l_title := l_newDisplay.getTitle_0()
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_SETTING_).append_1(l_title).append_1(this.f__DISPLAY_).append_1(StringUtil.getInstance_0().toString_1(l_newDisplay)).toString_0(), this, this.f_SET_DISPLAY)
        }
        l_display := this.getDisplay_0()
        l_display.setCurrent_1(l_newDisplay)
    }
    getDisplay_0() {
        return Display.getDisplay_1(this)
    }
    getCurrentDisplayable_0() {
        return Display.getDisplay_1(this).getCurrent_0()
    }
    setDestroyed_1(l_destroyed) {
        this.f_midletDestroyed := l_destroyed
    }
    isDestroyed_0() {
        return this.f_midletDestroyed
    }
    startApp_0() {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    pauseApp_0() {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    destroyAppInRunnable_2(l_unconditional, l_isProgress) {
    }
    destroyApp_1(l_unconditional) {
        l_METHOD_NAME := "AllBinaryMidlet::destroyApp"
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, l_METHOD_NAME)
            PreLogUtil.put_3(Memory.getInfo_0(), this, l_METHOD_NAME)
            this.setDestroyed_1(true)
        } catch Any as jcaughtN88062e {
            jcaughtN88062 := JR.caught(jcaughtN88062e)
            if (JR.instanceOf(jcaughtN88062, "Exception")) {
                l_e := jcaughtN88062
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, l_METHOD_NAME, l_e)
            } else {
                throw jcaughtN88062
            }
        }
    }
    setStartStateHashtable_1(l_hashtable) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(CommonLabels.getInstance_0().f_START_LABEL).append_1(StringUtil.getInstance_0().toString_1(l_hashtable)).toString_0(), this, "setStartStateHashtable")
        this.f_hashtable := l_hashtable
    }
    getStartStateHashtable_0() {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(CommonLabels.getInstance_0().f_START_LABEL).append_1(StringUtil.getInstance_0().toString_1(this.f_hashtable)).toString_0(), this, "getStartStateHashtable")
        return this.f_hashtable
    }
    getCurrentStateHashtable_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "getStateHashtable")
        return StdUtil.getInstance_0().f_NULL_TABLE
    }
    commandAction_2(l_command, l_displayable) {
    }
}


