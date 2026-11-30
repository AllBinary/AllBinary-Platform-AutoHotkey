; Generated Code Do Not Modify
; package org.allbinary.graphics.displayable.screen

class WebCommandProcessor extends JObject {
    f_logUtil := JNull
    f_aboutCommandProcessor := JNull
    f_WEB_VIEW_ACTIVITY := JNull
    f_list := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "WebCommandProcessor")
            return
        WebCommandProcessor.f_instance := WebCommandProcessor().jinit_WebCommandProcessor_0()
    }

    initFields_WebCommandProcessor() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_aboutCommandProcessor := AboutCommandProcessor.getInstance_0()
        this.f_WEB_VIEW_ACTIVITY := "org.allbinary.android.activity.WebViewActivity"
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }

    jinit_WebCommandProcessor_0() {
        this.jinit_JObject_0()
        this.initFields_WebCommandProcessor()
        return this
    }
    static getInstance_0() {
        return WebCommandProcessor.f_instance
    }
    process_3(l_midletCommandListener, l_command, l_canvas) {
        try {
            l_context := this.f_aboutCommandProcessor.getContext_0()
            l_intent := Intent().jinit_Intent_2(l_context, TsUtil.getInstance_0().getClassClassLoader_1(this).loadClass_1(this.f_WEB_VIEW_ACTIVITY))
            l_intent.putExtra_2(this.f_aboutCommandProcessor.f_URL, this.f_list.removeAt_1(0))
            l_intent.setFlags_1(Intent.f_FLAG_ACTIVITY_NEW_TASK)
            l_context.startActivity_1(l_intent)
        } catch Any as jcaughtN77001e {
            jcaughtN77001 := JR.caught(jcaughtN77001e)
            if (JR.instanceOf(jcaughtN77001, "ClassNotFoundException")) {
                l_e := jcaughtN77001
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "process", l_e)
            } else {
                throw jcaughtN77001
            }
        }
    }
}


