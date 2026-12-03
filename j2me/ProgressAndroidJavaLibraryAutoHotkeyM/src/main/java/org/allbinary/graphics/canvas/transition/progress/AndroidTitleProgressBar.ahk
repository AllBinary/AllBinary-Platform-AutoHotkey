; Generated Code Do Not Modify
; package org.allbinary.graphics.canvas.transition.progress

class AndroidTitleProgressBar extends ProgressCanvas {
    f_showTitleProgressBarRunnable := JNull
    f_dismissTitleProgressBarRunnable := JNull
    f_progressDialogPortionSetProgressRunnable := JNull
    f_progressDialogSetProgressRunnable := JNull
    f_progressActivity := JNull
    f_portion := 0

    initFields_AndroidTitleProgressBar() {
        this.f_showTitleProgressBarRunnable := AndroidTitleProgressBar_ShowTitleProgressBarRunnable().jinit_AndroidTitleProgressBar_ShowTitleProgressBarRunnable_1(this)
        this.f_dismissTitleProgressBarRunnable := AndroidTitleProgressBar_DismissTitleProgressBarRunnable().jinit_AndroidTitleProgressBar_DismissTitleProgressBarRunnable_1(this)
        this.f_progressDialogPortionSetProgressRunnable := AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable().jinit_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable_1(this)
        this.f_progressDialogSetProgressRunnable := AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable().jinit_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable_1(this)
        this.f_progressActivity := NullProgressActivity.f_NULL_PROGRESS_ACTIVITY
        this.f_portion := 0
    }
    jinit_AndroidTitleProgressBar_3(l_title, l_backgroundBasicColor, l_foregroundBasicColor) {
        this.jinit_ProgressCanvas_3(l_title, l_backgroundBasicColor, l_foregroundBasicColor)
        this.initFields_AndroidTitleProgressBar()
        return this
    }
    init_1_ProgressActivityInterface(l_activity) {
        this.f_progressActivity := l_activity
    }
    isInitialized_0() {
        if ((!JR.eq(this.f_progressActivity, NullProgressActivity.f_NULL_PROGRESS_ACTIVITY))) {
            return true
        } else {
            return false
        }
    }
    start_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_START_METHOD_NAME)
            super.start_0()
            this.f_progressActivity.runOnUiThread_1(this.f_showTitleProgressBarRunnable)
        } catch Any as jcaughtN82322e {
            jcaughtN82322 := JR.caught(jcaughtN82322e)
            if (JR.instanceOf(jcaughtN82322, "Exception")) {
                l_e := jcaughtN82322
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_START_METHOD_NAME, l_e)
            } else {
                throw jcaughtN82322
            }
        }
    }
    end_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_END_METHOD_NAME)
            this.f_progressActivity.runOnUiThread_1(this.f_dismissTitleProgressBarRunnable)
            super.end_0()
        } catch Any as jcaughtN82599e {
            jcaughtN82599 := JR.caught(jcaughtN82599e)
            if (JR.instanceOf(jcaughtN82599, "Exception")) {
                l_e := jcaughtN82599
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_END_METHOD_NAME, l_e)
            } else {
                throw jcaughtN82599
            }
        }
    }
    addPortion_3(l_value, l_text, l_index) {
        try {
            super.addPortion_3(l_value, l_text, l_index)
            this.f_portion := l_value
            this.f_progressActivity.runOnUiThread_1(this.f_progressDialogPortionSetProgressRunnable)
        } catch Any as jcaughtN82876e {
            jcaughtN82876 := JR.caught(jcaughtN82876e)
            if (JR.instanceOf(jcaughtN82876, "Exception")) {
                l_e := jcaughtN82876
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_ADD_PORTION, l_e)
            } else {
                throw jcaughtN82876
            }
        }
    }
    addNormalPortion_2(l_value, l_text) {
        try {
            super.addNormalPortion_2(l_value, l_text)
            this.f_portion := l_value
            this.f_progressActivity.runOnUiThread_1(this.f_progressDialogPortionSetProgressRunnable)
        } catch Any as jcaughtN83179e {
            jcaughtN83179 := JR.caught(jcaughtN83179e)
            if (JR.instanceOf(jcaughtN83179, "Exception")) {
                l_e := jcaughtN83179
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_ADD_PORTION, l_e)
            } else {
                throw jcaughtN83179
            }
        }
    }
    setValue_1(l_value) {
        try {
            super.setValue_1(l_value)
            this.f_progressActivity.runOnUiThread_1(this.f_progressDialogSetProgressRunnable)
        } catch Any as jcaughtN83461e {
            jcaughtN83461 := JR.caught(jcaughtN83461e)
            if (JR.instanceOf(jcaughtN83461, "Exception")) {
                l_e := jcaughtN83461
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "setValue", l_e)
            } else {
                throw jcaughtN83461
            }
        }
    }
    waitUntilDisplayed_0() {
    }
    paint_1(l_graphics) {
    }
    init_1_AllBinaryMidlet(a1) {
        return JR.superCall(ProgressCanvas, this, "init_1", "init_1", a1)
    }
    init_1(a1) {
        if (JR.isA(a1, "ProgressActivityInterface"))
            return this.init_1_ProgressActivityInterface(a1)
        if (JR.isA(a1, "AllBinaryMidlet"))
            return this.init_1_AllBinaryMidlet(a1)
        return this.init_1_ProgressActivityInterface(a1)
    }
}

class AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable extends JObject {
    static jinterfaces := " Runnable "
    f_androidTitleProgressBar := JNull

    initFields_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable() {
    }
        jinit_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable_1(l_androidTitleProgressBar) {
            this.jinit_JObject_0()
            this.initFields_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable()
            this.f_androidTitleProgressBar := l_androidTitleProgressBar
            return this
        }
        run_0() {
            l_logUtil := LogUtil.getInstance_0()
            l_commonStrings := CommonStrings.getInstance_0()
            try {
                l_value := JR.d2i(this.f_androidTitleProgressBar.getValue_0())
                this.f_androidTitleProgressBar.f_progressActivity.onTitleProgressBarSetProgress_1(l_value)
            } catch Any as jcaughtN80092e {
                jcaughtN80092 := JR.caught(jcaughtN80092e)
                if (JR.instanceOf(jcaughtN80092, "Exception")) {
                    l_e := jcaughtN80092
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
                } else {
                    throw jcaughtN80092
                }
            }
        }
}

class AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable extends JObject {
    static jinterfaces := " Runnable "
    f_androidTitleProgressBar := JNull

    initFields_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable() {
    }
        jinit_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable_1(l_androidTitleProgressBar) {
            this.jinit_JObject_0()
            this.initFields_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable()
            this.f_androidTitleProgressBar := l_androidTitleProgressBar
            return this
        }
        run_0() {
            l_logUtil := LogUtil.getInstance_0()
            l_commonStrings := CommonStrings.getInstance_0()
            try {
                l_value := JR.d2i(((this.f_androidTitleProgressBar.getValue_0() + JR.fdiv(this.f_androidTitleProgressBar.getMaxValue_0(), this.f_androidTitleProgressBar.f_portion))))
                this.f_androidTitleProgressBar.f_progressActivity.onTitleProgressBarSetProgress_1(l_value)
            } catch Any as jcaughtN80565e {
                jcaughtN80565 := JR.caught(jcaughtN80565e)
                if (JR.instanceOf(jcaughtN80565, "Exception")) {
                    l_e := jcaughtN80565
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
                } else {
                    throw jcaughtN80565
                }
            }
        }
}

class AndroidTitleProgressBar_ShowTitleProgressBarRunnable extends JObject {
    static jinterfaces := " Runnable "
    f_androidTitleProgressBar := JNull

    initFields_AndroidTitleProgressBar_ShowTitleProgressBarRunnable() {
    }
        jinit_AndroidTitleProgressBar_ShowTitleProgressBarRunnable_1(l_androidTitleProgressBar) {
            this.jinit_JObject_0()
            this.initFields_AndroidTitleProgressBar_ShowTitleProgressBarRunnable()
            this.f_androidTitleProgressBar := l_androidTitleProgressBar
            return this
        }
        run_0() {
            l_logUtil := LogUtil.getInstance_0()
            l_commonStrings := CommonStrings.getInstance_0()
            try {
                l_maxValue := JR.d2i(this.f_androidTitleProgressBar.getMaxValue_0())
                this.f_androidTitleProgressBar.f_progressActivity.onShowTitleProgressBar_2(l_maxValue, false)
            } catch Any as jcaughtN81090e {
                jcaughtN81090 := JR.caught(jcaughtN81090e)
                if (JR.instanceOf(jcaughtN81090, "Exception")) {
                    l_e := jcaughtN81090
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
                } else {
                    throw jcaughtN81090
                }
            }
        }
}

class AndroidTitleProgressBar_DismissTitleProgressBarRunnable extends JObject {
    static jinterfaces := " Runnable "
    f_androidTitleProgressBar := JNull

    initFields_AndroidTitleProgressBar_DismissTitleProgressBarRunnable() {
    }
        jinit_AndroidTitleProgressBar_DismissTitleProgressBarRunnable_1(l_androidTitleProgressBar) {
            this.jinit_JObject_0()
            this.initFields_AndroidTitleProgressBar_DismissTitleProgressBarRunnable()
            this.f_androidTitleProgressBar := l_androidTitleProgressBar
            return this
        }
        run_0() {
            l_logUtil := LogUtil.getInstance_0()
            l_commonStrings := CommonStrings.getInstance_0()
            try {
                this.f_androidTitleProgressBar.f_progressActivity.onDismissTitleProgressBar_0()
            } catch Any as jcaughtN81567e {
                jcaughtN81567 := JR.caught(jcaughtN81567e)
                if (JR.instanceOf(jcaughtN81567, "Exception")) {
                    l_e := jcaughtN81567
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
                } else {
                    throw jcaughtN81567
                }
            }
        }
}


