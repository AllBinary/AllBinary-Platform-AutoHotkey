; Generated Code Do Not Modify
; package org.allbinary.android

class ToastUtil extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ToastUtil")
            return
        ToastUtil.f_instance := ToastUtil().jinit_ToastUtil_0()
    }

    initFields_ToastUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_ToastUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ToastUtil()
        return this
    }
    static getInstance_0() {
        return ToastUtil.f_instance
    }
    makeToast_4(l_view, l_context, l_message, l_time) {
        l_view.post_1(ToastUtil_MakeToast().jinit_ToastUtil_MakeToast_3(l_context, l_message, l_time))
    }
}

class ToastUtil_MakeToast extends JObject {
    static jinterfaces := " Runnable "
    f_context := JNull
    f_string := JNull
    f_time := 0

    initFields_ToastUtil_MakeToast() {
    }
        jinit_ToastUtil_MakeToast_3(l_context, l_string, l_time) {
            this.jinit_JObject_0()
            this.initFields_ToastUtil_MakeToast()
            this.f_context := l_context
            this.f_string := l_string
            this.f_time := l_time
            return this
        }
        run_0() {
            l_logUtil := LogUtil.getInstance_0()
            try {
                Toast.makeText_3(this.f_context, this.f_string, this.f_time).show_0()
            } catch Any as jcaughtN68025e {
                jcaughtN68025 := JR.caught(jcaughtN68025e)
                if (JR.instanceOf(jcaughtN68025, "Exception")) {
                    l_e := jcaughtN68025
                l_commonStrings := CommonStrings.getInstance_0()
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
                } else {
                    throw jcaughtN68025
                }
            }
        }
}


