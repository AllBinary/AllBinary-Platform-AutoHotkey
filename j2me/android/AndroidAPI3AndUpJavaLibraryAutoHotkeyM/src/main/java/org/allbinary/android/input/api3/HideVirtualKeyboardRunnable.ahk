; Generated Code Do Not Modify
; package org.allbinary.android.input.api3

class HideVirtualKeyboardRunnable extends JObject {
    static jinterfaces := " Runnable "
    f_logUtil := JNull
    f_activity := JNull

    initFields_HideVirtualKeyboardRunnable() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_HideVirtualKeyboardRunnable_1(l_activity) {
        this.jinit_JObject_0()
        this.initFields_HideVirtualKeyboardRunnable()
        this.f_activity := l_activity
        return this
    }
    run_0() {
        l_commonStrings := CommonStrings.getInstance_0()
        try {
            l_inputMethodManager := this.f_activity.getSystemService_1(Context.f_INPUT_METHOD_SERVICE)
            l_viewCompositeInterface := this.f_activity
            if ((l_viewCompositeInterface == JNull)) {
                ForcedLogUtil.log_2("Activity Null", this)
            }
            l_view := l_viewCompositeInterface.getView_0()
            if ((l_view.getWindowToken_0() == JNull)) {
                this.f_logUtil.putF_3("Unable to hide virtual keyboard as window token is null - This usually happens during loading when the view is not attached to a window", this, l_commonStrings.f_RUN)
                return
            }
            l_token := l_view.getWindowToken_0()
            l_inputMethodManager.hideSoftInputFromWindow_2(l_token, 0)
        } catch Any as jcaughtN67694e {
            jcaughtN67694 := JR.caught(jcaughtN67694e)
            if (JR.instanceOf(jcaughtN67694, "Exception")) {
                l_e := jcaughtN67694
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN67694
            }
        }
    }
}


