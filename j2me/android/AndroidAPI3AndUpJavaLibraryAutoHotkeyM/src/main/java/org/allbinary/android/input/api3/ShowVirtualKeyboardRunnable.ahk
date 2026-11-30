; Generated Code Do Not Modify
; package org.allbinary.android.input.api3

class ShowVirtualKeyboardRunnable extends JObject {
    static jinterfaces := " Runnable "
    f_logUtil := JNull
    f_activity := JNull

    initFields_ShowVirtualKeyboardRunnable() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_ShowVirtualKeyboardRunnable_1(l_activity) {
        this.jinit_JObject_0()
        this.initFields_ShowVirtualKeyboardRunnable()
        this.f_activity := l_activity
        return this
    }
    run_0() {
        try {
            l_inputMethodManager := this.f_activity.getSystemService_1(Context.f_INPUT_METHOD_SERVICE)
            l_viewCompositeInterface := this.f_activity
            if ((l_viewCompositeInterface == JNull)) {
                ForcedLogUtil.log_2("Activity Null", this)
            }
            l_view := l_viewCompositeInterface.getView_0()
            l_inputMethodManager.toggleSoftInputFromWindow_3(l_view.getWindowToken_0(), InputMethodManager.f_SHOW_FORCED, 0)
        } catch Any as jcaughtN67628e {
            jcaughtN67628 := JR.caught(jcaughtN67628e)
            if (JR.instanceOf(jcaughtN67628, "Exception")) {
                l_e := jcaughtN67628
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN67628
            }
        }
    }
}


